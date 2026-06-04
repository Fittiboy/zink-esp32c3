const GpioPinReg = @import("gpio_pin_reg.zig").GpioPinReg;

const GPIO_BASE_ADDR: u32 = 0x6000_4000;
const EN_W1TS_OFFSET: u32 = 0x0024;
const OUT_W1TS_OFFSET: u32 = 0x0008;
const OUT_W1TC_OFFSET: u32 = 0x000C;

const GPIO_EN_W1TS: *volatile u32 = @ptrFromInt(GPIO_BASE_ADDR + EN_W1TS_OFFSET);
const GPIO_OUT_W1TS: *volatile u32 = @ptrFromInt(GPIO_BASE_ADDR + OUT_W1TS_OFFSET);
const GPIO_OUT_W1TC: *volatile u32 = @ptrFromInt(GPIO_BASE_ADDR + OUT_W1TC_OFFSET);

pub export fn main() void {
    const pin8_mask = blk: {
        var mask: GpioPinReg = .{ .raw = 0 };
        mask.bits.p8 = true;
        break :blk mask;
    };

    GPIO_EN_W1TS.* = pin8_mask.raw;

    while (true) {
        GPIO_OUT_W1TS.* = pin8_mask.raw;
        for (0..3333333) |_| asm volatile ("nop");
        GPIO_OUT_W1TC.* = pin8_mask.raw;
        for (0..3333333) |_| asm volatile ("nop");
    }
}
