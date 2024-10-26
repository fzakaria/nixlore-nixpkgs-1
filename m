From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: linux-rt_latest
Date: Sat, 26 Oct 2024 08:46:45 +0000
Message-ID: <351387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351387
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *linux-rt_latest*

### Build log

```
$ nix-build -A linux-rt_latest
these 2 derivations will be built:
  /nix/store/4ja466mpii1r278h5c77z7ayy2c2rzvj-linux-config-6.6.52-rt43.drv
  /nix/store/0gkaf6asf7mx5yhr8f4q5zg7v3zffh91-linux-rt-6.6.52-rt43.drv
building '/nix/store/4ja466mpii1r278h5c77z7ayy2c2rzvj-linux-config-6.6.52-rt43.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/2rz94d37bq4bw4n16zxq5sszziy7hmc1-linux-6.6.52.tar.xz
source root is linux-6.6.52
setting SOURCE_DATE_EPOCH to timestamp 1726680250 of file linux-6.6.52/virt/lib/irqbypass.c
Running phase: patchPhase
applying patch /nix/store/jdqmdv0axrsfn1c5v3z7k0bb0rbs0hn9-patch-6.6.52-rt43.patch.xz
patching file arch/arm/Kconfig
patching file arch/arm/mm/fault.c
patching file arch/arm/vfp/vfpmodule.c
patching file arch/arm64/Kconfig
patching file arch/powerpc/Kconfig
patching file arch/powerpc/include/asm/stackprotector.h
patching file arch/powerpc/kernel/traps.c
patching file arch/powerpc/kvm/Kconfig
patching file arch/powerpc/platforms/pseries/Kconfig
patching file arch/powerpc/platforms/pseries/iommu.c
patching file arch/riscv/Kconfig
patching file arch/riscv/include/asm/cpufeature.h
patching file arch/riscv/include/asm/thread_info.h
patching file arch/riscv/kernel/cpufeature.c
patching file arch/riscv/kernel/smpboot.c
patching file arch/x86/Kconfig
patching file arch/x86/include/asm/thread_info.h
patching file drivers/acpi/processor_idle.c
patching file drivers/block/zram/zram_drv.c
patching file drivers/block/zram/zram_drv.h
patching file drivers/gpu/drm/amd/display/amdgpu_dm/dc_fpu.c
patching file drivers/gpu/drm/amd/display/dc/dcn20/dcn20_resource.c
patching file drivers/gpu/drm/amd/display/dc/dcn21/dcn21_resource.c
patching file drivers/gpu/drm/amd/display/dc/dml/dcn20/dcn20_fpu.c
patching file drivers/gpu/drm/amd/display/dc/dml/dcn20/dcn20_fpu.h
patching file drivers/gpu/drm/i915/Kconfig
patching file drivers/gpu/drm/i915/display/intel_crtc.c
patching file drivers/gpu/drm/i915/display/intel_vblank.c
patching file drivers/gpu/drm/i915/gt/intel_breadcrumbs.c
patching file drivers/gpu/drm/i915/gt/intel_execlists_submission.c
patching file drivers/gpu/drm/i915/gt/intel_reset.c
patching file drivers/gpu/drm/i915/gt/uc/intel_guc.h
patching file drivers/gpu/drm/i915/i915_request.c
patching file drivers/gpu/drm/i915/i915_trace.h
patching file drivers/gpu/drm/i915/i915_utils.h
patching file drivers/tty/serial/21285.c
patching file drivers/tty/serial/8250/8250_aspeed_vuart.c
patching file drivers/tty/serial/8250/8250_bcm7271.c
patching file drivers/tty/serial/8250/8250_core.c
patching file drivers/tty/serial/8250/8250_dma.c
patching file drivers/tty/serial/8250/8250_dw.c
patching file drivers/tty/serial/8250/8250_exar.c
patching file drivers/tty/serial/8250/8250_fsl.c
patching file drivers/tty/serial/8250/8250_mtk.c
patching file drivers/tty/serial/8250/8250_omap.c
patching file drivers/tty/serial/8250/8250_pci1xxxx.c
patching file drivers/tty/serial/8250/8250_port.c
patching file drivers/tty/serial/altera_jtaguart.c
patching file drivers/tty/serial/altera_uart.c
patching file drivers/tty/serial/amba-pl010.c
patching file drivers/tty/serial/amba-pl011.c
patching file drivers/tty/serial/apbuart.c
patching file drivers/tty/serial/ar933x_uart.c
patching file drivers/tty/serial/arc_uart.c
patching file drivers/tty/serial/atmel_serial.c
patching file drivers/tty/serial/bcm63xx_uart.c
patching file drivers/tty/serial/cpm_uart.c
patching file drivers/tty/serial/digicolor-usart.c
patching file drivers/tty/serial/dz.c
patching file drivers/tty/serial/fsl_linflexuart.c
patching file drivers/tty/serial/fsl_lpuart.c
patching file drivers/tty/serial/icom.c
patching file drivers/tty/serial/imx.c
patching file drivers/tty/serial/ip22zilog.c
patching file drivers/tty/serial/jsm/jsm_neo.c
patching file drivers/tty/serial/jsm/jsm_tty.c
patching file drivers/tty/serial/liteuart.c
patching file drivers/tty/serial/lpc32xx_hs.c
patching file drivers/tty/serial/ma35d1_serial.c
patching file drivers/tty/serial/mcf.c
patching file drivers/tty/serial/men_z135_uart.c
patching file drivers/tty/serial/meson_uart.c
patching file drivers/tty/serial/milbeaut_usio.c
patching file drivers/tty/serial/mpc52xx_uart.c
patching file drivers/tty/serial/mps2-uart.c
patching file drivers/tty/serial/msm_serial.c
patching file drivers/tty/serial/mvebu-uart.c
patching file drivers/tty/serial/omap-serial.c
patching file drivers/tty/serial/owl-uart.c
patching file drivers/tty/serial/pch_uart.c
patching file drivers/tty/serial/pic32_uart.c
patching file drivers/tty/serial/pmac_zilog.c
patching file drivers/tty/serial/pxa.c
patching file drivers/tty/serial/qcom_geni_serial.c
patching file drivers/tty/serial/rda-uart.c
patching file drivers/tty/serial/rp2.c
patching file drivers/tty/serial/sa1100.c
patching file drivers/tty/serial/samsung_tty.c
patching file drivers/tty/serial/sb1250-duart.c
patching file drivers/tty/serial/sc16is7xx.c
patching file drivers/tty/serial/serial-tegra.c
patching file drivers/tty/serial/serial_core.c
patching file drivers/tty/serial/serial_mctrl_gpio.c
patching file drivers/tty/serial/serial_port.c
patching file drivers/tty/serial/serial_txx9.c
patching file drivers/tty/serial/sh-sci.c
patching file drivers/tty/serial/sifive.c
patching file drivers/tty/serial/sprd_serial.c
patching file drivers/tty/serial/st-asc.c
patching file drivers/tty/serial/stm32-usart.c
patching file drivers/tty/serial/sunhv.c
patching file drivers/tty/serial/sunplus-uart.c
patching file drivers/tty/serial/sunsab.c
patching file drivers/tty/serial/sunsu.c
patching file drivers/tty/serial/sunzilog.c
patching file drivers/tty/serial/timbuart.c
patching file drivers/tty/serial/uartlite.c
patching file drivers/tty/serial/ucc_uart.c
patching file drivers/tty/serial/vt8500_serial.c
patching file drivers/tty/serial/xilinx_uartps.c
patching file drivers/tty/tty_io.c
patching file fs/proc/consoles.c
patching file include/linux/bottom_half.h
patching file include/linux/console.h
patching file include/linux/entry-common.h
patching file include/linux/entry-kvm.h
patching file include/linux/interrupt.h
patching file include/linux/netdevice.h
patching file include/linux/printk.h
patching file include/linux/sched.h
patching file include/linux/sched/idle.h
patching file include/linux/sched/rt.h
patching file include/linux/serial_8250.h
patching file include/linux/serial_core.h
patching file include/linux/thread_info.h
patching file include/linux/trace_events.h
patching file kernel/Kconfig.preempt
patching file kernel/entry/common.c
patching file kernel/entry/kvm.c
patching file kernel/futex/pi.c
patching file kernel/futex/requeue.c
patching file kernel/ksysfs.c
patching file kernel/locking/lockdep.c
patching file kernel/locking/rtmutex.c
patching file kernel/locking/rwbase_rt.c
patching file kernel/locking/rwsem.c
patching file kernel/locking/spinlock_rt.c
patching file kernel/locking/ww_rt_mutex.c
patching file kernel/panic.c
patching file kernel/printk/Makefile
patching file kernel/printk/internal.h
patching file kernel/printk/nbcon.c
patching file kernel/printk/printk.c
patching file kernel/printk/printk_ringbuffer.c
patching file kernel/printk/printk_ringbuffer.h
patching file kernel/printk/printk_safe.c
patching file kernel/rcu/rcutorture.c
patching file kernel/rcu/tree_stall.h
patching file kernel/sched/core.c
patching file kernel/sched/debug.c
patching file kernel/sched/fair.c
patching file kernel/sched/features.h
patching file kernel/sched/idle.c
patching file kernel/sched/rt.c
patching file kernel/sched/sched.h
patching file kernel/signal.c
patching file kernel/softirq.c
patching file kernel/time/hrtimer.c
patching file kernel/time/tick-sched.c
patching file kernel/time/timer.c
patching file kernel/trace/trace.c
patching file kernel/trace/trace_output.c
patching file localversion-rt
patching file net/core/dev.c
patching file net/core/skbuff.c
applying patch /nix/store/mnlqwys9dxznjcvq4w3s0435s9ql8qv8-bridge-stp-helper.patch
patching file net/bridge/br_private.h
Hunk #1 succeeded at 51 with fuzz 2 (offset 12 lines).
applying patch /nix/store/mbz5gln1q4swlzmqs2399br98qjif9kn-request-key-helper.patch
patching file security/keys/request_key.c
Hunk #1 succeeded at 117 (offset 3 lines).
applying patch /nix/store/6nns7vkb92g73ry8pkppf65xg7vl160k-export-rt-sched-migrate.patch
patching file kernel/sched/core.c
Hunk #1 succeeded at 2441 (offset 629 lines).
Hunk #2 succeeded at 2476 (offset 633 lines).
applying patch /nix/store/9kcpsj3kbx249nd7bz8lg0kyqv0y4h9c-?id=306ed1728e8438caed30332e1ab46b28c25fe3d8
patching file net/netfilter/xt_NFLOG.c
Hunk #1 FAILED at 79.
1 out of 1 hunk FAILED -- saving rejects to file net/netfilter/xt_NFLOG.c.rej
patching file net/netfilter/xt_TRACE.c
Hunk #1 FAILED at 49.
1 out of 1 hunk FAILED -- saving rejects to file net/netfilter/xt_TRACE.c.rej
patching file net/netfilter/xt_mark.c
Hunk #1 FAILED at 62.
1 out of 1 hunk FAILED -- saving rejects to file net/netfilter/xt_mark.c.rej
error: builder for '/nix/store/4ja466mpii1r278h5c77z7ayy2c2rzvj-linux-config-6.6.52-rt43.drv' failed with exit code 1;
```

### Additional context

Probably the `netfilter-typo-fix`.

### Notify maintainers

@K900 

### Metadata

nixos-unstable at 41dea55321e5a999b17033296ac05fe8a8b5a257

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/351387
