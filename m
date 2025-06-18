From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.nvidiaPackages.vulkan_beta: 570.123.14 -> 570.123.18
Date: Wed, 18 Jun 2025 02:50:36 +0000
Message-ID: <415646.c2982468082@nixpkgs.nixlore.dev>
In-Reply-To: <415646@nixpkgs.nixlore.dev>
References: <415646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415646#issuecomment-2982468082
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 415646`
Commit: `96759f1c9ef9a44779ad6b35ffa7270201a5460a`

---
### `x86_64-linux`

  :x: 10 packages failed to build:

- linuxKernel.packages.linux_5_4.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_5_4.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_5_4.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_5_4.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_5_4.nvidia_x11_vulkan_beta_open
- linuxPackages-libre.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_libre.nvidia_x11_vulkan_beta)
- linuxPackages-libre.nvidia_x11_vulkan_beta.bin (linuxKernel.packages.linux_libre.nvidia_x11_vulkan_beta.bin)
- linuxPackages-libre.nvidia_x11_vulkan_beta.firmware (linuxKernel.packages.linux_libre.nvidia_x11_vulkan_beta.firmware)
- linuxPackages-libre.nvidia_x11_vulkan_beta.lib32 (linuxKernel.packages.linux_libre.nvidia_x11_vulkan_beta.lib32)
- linuxPackages-libre.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_libre.nvidia_x11_vulkan_beta_open)

  :white_check_mark: 90 packages built:

- linuxKernel.packages.linux_5_10.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_5_10.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_5_10.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_5_10.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_5_10.nvidia_x11_vulkan_beta_open
- linuxPackages_5_10_hardened.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_5_10_hardened.nvidia_x11_vulkan_beta)
- linuxPackages_5_10_hardened.nvidia_x11_vulkan_beta.bin (linuxKernel.packages.linux_5_10_hardened.nvidia_x11_vulkan_beta.bin)
- linuxPackages_5_10_hardened.nvidia_x11_vulkan_beta.firmware (linuxKernel.packages.linux_5_10_hardened.nvidia_x11_vulkan_beta.firmware)
- linuxPackages_5_10_hardened.nvidia_x11_vulkan_beta.lib32 (linuxKernel.packages.linux_5_10_hardened.nvidia_x11_vulkan_beta.lib32)
- linuxPackages_5_10_hardened.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_5_10_hardened.nvidia_x11_vulkan_beta_open)
- linuxKernel.packages.linux_5_15.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_5_15.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_5_15.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_5_15.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_5_15.nvidia_x11_vulkan_beta_open
- linuxPackages_5_15_hardened.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_5_15_hardened.nvidia_x11_vulkan_beta)
- linuxPackages_5_15_hardened.nvidia_x11_vulkan_beta.bin (linuxKernel.packages.linux_5_15_hardened.nvidia_x11_vulkan_beta.bin)
- linuxPackages_5_15_hardened.nvidia_x11_vulkan_beta.firmware (linuxKernel.packages.linux_5_15_hardened.nvidia_x11_vulkan_beta.firmware)
- linuxPackages_5_15_hardened.nvidia_x11_vulkan_beta.lib32 (linuxKernel.packages.linux_5_15_hardened.nvidia_x11_vulkan_beta.lib32)
- linuxPackages_5_15_hardened.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_5_15_hardened.nvidia_x11_vulkan_beta_open)
- linuxKernel.packages.linux_6_1.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_6_1.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_6_1.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_6_1.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_6_1.nvidia_x11_vulkan_beta_open
- linuxPackages.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_6_12.nvidia_x11_vulkan_beta)
- linuxPackages.nvidia_x11_vulkan_beta.bin (linuxKernel.packages.linux_6_12.nvidia_x11_vulkan_beta.bin)
- linuxPackages.nvidia_x11_vulkan_beta.firmware (linuxKernel.packages.linux_6_12.nvidia_x11_vulkan_beta.firmware)
- linuxPackages.nvidia_x11_vulkan_beta.lib32 (linuxKernel.packages.linux_6_12.nvidia_x11_vulkan_beta.lib32)
- linuxPackages.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_6_12.nvidia_x11_vulkan_beta_open)
- linuxPackages_hardened.nvidia_x11_vulkan_beta (linuxPackages_6_12_hardened.nvidia_x11_vulkan_beta)
- linuxPackages_hardened.nvidia_x11_vulkan_beta.bin (linuxPackages_6_12_hardened.nvidia_x11_vulkan_beta.bin)
- linuxPackages_hardened.nvidia_x11_vulkan_beta.firmware (linuxPackages_6_12_hardened.nvidia_x11_vulkan_beta.firmware)
- linuxPackages_hardened.nvidia_x11_vulkan_beta.lib32 (linuxPackages_6_12_hardened.nvidia_x11_vulkan_beta.lib32)
- linuxPackages_hardened.nvidia_x11_vulkan_beta_open (linuxPackages_6_12_hardened.nvidia_x11_vulkan_beta_open)
- linuxKernel.packages.linux_6_13.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_6_13.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_6_13.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_6_13.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_6_13.nvidia_x11_vulkan_beta_open
- linuxPackages_6_13_hardened.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_6_13_hardened.nvidia_x11_vulkan_beta)
- linuxPackages_6_13_hardened.nvidia_x11_vulkan_beta.bin (linuxKernel.packages.linux_6_13_hardened.nvidia_x11_vulkan_beta.bin)
- linuxPackages_6_13_hardened.nvidia_x11_vulkan_beta.firmware (linuxKernel.packages.linux_6_13_hardened.nvidia_x11_vulkan_beta.firmware)
- linuxPackages_6_13_hardened.nvidia_x11_vulkan_beta.lib32 (linuxKernel.packages.linux_6_13_hardened.nvidia_x11_vulkan_beta.lib32)
- linuxPackages_6_13_hardened.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_6_13_hardened.nvidia_x11_vulkan_beta_open)
- linuxKernel.packages.linux_6_14.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_6_14.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_6_14.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_6_14.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_6_14.nvidia_x11_vulkan_beta_open
- linuxPackages_6_14_hardened.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_6_14_hardened.nvidia_x11_vulkan_beta)
- linuxPackages_6_14_hardened.nvidia_x11_vulkan_beta.bin (linuxKernel.packages.linux_6_14_hardened.nvidia_x11_vulkan_beta.bin)
- linuxPackages_6_14_hardened.nvidia_x11_vulkan_beta.firmware (linuxKernel.packages.linux_6_14_hardened.nvidia_x11_vulkan_beta.firmware)
- linuxPackages_6_14_hardened.nvidia_x11_vulkan_beta.lib32 (linuxKernel.packages.linux_6_14_hardened.nvidia_x11_vulkan_beta.lib32)
- linuxPackages_6_14_hardened.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_6_14_hardened.nvidia_x11_vulkan_beta_open)
- linuxPackages_6_1_hardened.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_6_1_hardened.nvidia_x11_vulkan_beta)
- linuxPackages_6_1_hardened.nvidia_x11_vulkan_beta.bin (linuxKernel.packages.linux_6_1_hardened.nvidia_x11_vulkan_beta.bin)
- linuxPackages_6_1_hardened.nvidia_x11_vulkan_beta.firmware (linuxKernel.packages.linux_6_1_hardened.nvidia_x11_vulkan_beta.firmware)
- linuxPackages_6_1_hardened.nvidia_x11_vulkan_beta.lib32 (linuxKernel.packages.linux_6_1_hardened.nvidia_x11_vulkan_beta.lib32)
- linuxPackages_6_1_hardened.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_6_1_hardened.nvidia_x11_vulkan_beta_open)
- linuxKernel.packages.linux_6_6.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_6_6.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_6_6.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_6_6.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_6_6.nvidia_x11_vulkan_beta_open
- linuxPackages_6_6_hardened.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_6_6_hardened.nvidia_x11_vulkan_beta)
- linuxPackages_6_6_hardened.nvidia_x11_vulkan_beta.bin (linuxKernel.packages.linux_6_6_hardened.nvidia_x11_vulkan_beta.bin)
- linuxPackages_6_6_hardened.nvidia_x11_vulkan_beta.firmware (linuxKernel.packages.linux_6_6_hardened.nvidia_x11_vulkan_beta.firmware)
- linuxPackages_6_6_hardened.nvidia_x11_vulkan_beta.lib32 (linuxKernel.packages.linux_6_6_hardened.nvidia_x11_vulkan_beta.lib32)
- linuxPackages_6_6_hardened.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_6_6_hardened.nvidia_x11_vulkan_beta_open)
- linuxPackages_ham.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_ham.nvidia_x11_vulkan_beta)
- linuxPackages_ham.nvidia_x11_vulkan_beta.bin (linuxKernel.packages.linux_ham.nvidia_x11_vulkan_beta.bin)
- linuxPackages_ham.nvidia_x11_vulkan_beta.firmware (linuxKernel.packages.linux_ham.nvidia_x11_vulkan_beta.firmware)
- linuxPackages_ham.nvidia_x11_vulkan_beta.lib32 (linuxKernel.packages.linux_ham.nvidia_x11_vulkan_beta.lib32)
- linuxPackages_ham.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_ham.nvidia_x11_vulkan_beta_open)
- linuxPackages_lqx.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_lqx.nvidia_x11_vulkan_beta)
- linuxPackages_lqx.nvidia_x11_vulkan_beta.bin (linuxKernel.packages.linux_lqx.nvidia_x11_vulkan_beta.bin)
- linuxPackages_lqx.nvidia_x11_vulkan_beta.firmware (linuxKernel.packages.linux_lqx.nvidia_x11_vulkan_beta.firmware)
- linuxPackages_lqx.nvidia_x11_vulkan_beta.lib32 (linuxKernel.packages.linux_lqx.nvidia_x11_vulkan_beta.lib32)
- linuxPackages_lqx.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_lqx.nvidia_x11_vulkan_beta_open)
- linuxPackages_xanmod.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_xanmod.nvidia_x11_vulkan_beta)
- linuxPackages_xanmod.nvidia_x11_vulkan_beta.bin (linuxKernel.packages.linux_xanmod.nvidia_x11_vulkan_beta.bin)
- linuxPackages_xanmod.nvidia_x11_vulkan_beta.firmware (linuxKernel.packages.linux_xanmod.nvidia_x11_vulkan_beta.firmware)
- linuxPackages_xanmod.nvidia_x11_vulkan_beta.lib32 (linuxKernel.packages.linux_xanmod.nvidia_x11_vulkan_beta.lib32)
- linuxPackages_xanmod.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_xanmod.nvidia_x11_vulkan_beta_open)
- linuxPackages_xanmod_latest.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_vulkan_beta, linuxPackages_xanmod_stable.nvidia_x11_vulkan_beta)
- linuxPackages_xanmod_latest.nvidia_x11_vulkan_beta.bin (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_vulkan_beta.bin, linuxPackages_xanmod_stable.nvidia_x11_vulkan_beta.bin)
- linuxPackages_xanmod_latest.nvidia_x11_vulkan_beta.firmware (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_vulkan_beta.firmware, linuxPackages_xanmod_stable.nvidia_x11_vulkan_beta.firmware)
- linuxPackages_xanmod_latest.nvidia_x11_vulkan_beta.lib32 (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_vulkan_beta.lib32, linuxPackages_xanmod_stable.nvidia_x11_vulkan_beta.lib32)
- linuxPackages_xanmod_latest.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_vulkan_beta_open, linuxPackages_xanmod_stable.nvidia_x11_vulkan_beta_open)

---

Error logs: `x86_64-linux`

linuxKernel.packages.linux_5_4.nvidia_x11_vulkan_beta
<pre>  181 |     nv_drm_connector_for_each_possible_encoder(connector, encoder) {
      |     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/kernel/nvidia-drm/nvidia-drm-helper.h:510:5: note: each undeclared identifier is reported only once for each function it appears in
  510 |     drm_connector_for_each_possible_encoder(connector, encoder)
      |     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/kernel/nvidia-drm/nvidia-drm-connector.c:181:5: note: in expansion of macro 'nv_drm_connector_for_each_possible_encoder'
  181 |     nv_drm_connector_for_each_possible_encoder(connector, encoder) {
      |     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/kernel/nvidia-drm/nvidia-drm-connector.c:181:68: error: expected ';' before '{' token
  181 |     nv_drm_connector_for_each_possible_encoder(connector, encoder) {
      |                                                                    ^
/build/kernel/nvidia-drm/nvidia-drm-connector.c:163:25: warning: unused variable 'encoder' [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-unused-variable-Wunused-variable8;;]
  163 |     struct drm_encoder *encoder;
      |                         ^~~~~~~
make[3]: *** [/nix/store/1jfwss71fyvz6mx4m4zzi296l4jv4496-linux-5.4.294-dev/lib/modules/5.4.294/source/scripts/Makefile.build:262: /build/kernel/nvidia-drm/nvidia-drm-connector.o] Error 1
make[3]: *** Waiting for unfinished jobs....
make[2]: *** [/nix/store/1jfwss71fyvz6mx4m4zzi296l4jv4496-linux-5.4.294-dev/lib/modules/5.4.294/source/Makefile:1770: /build/kernel] Error 2
make[1]: *** [Makefile:186: sub-make] Error 2
make[1]: Leaving directory '/nix/store/1jfwss71fyvz6mx4m4zzi296l4jv4496-linux-5.4.294-dev/lib/modules/5.4.294/source'
make: *** [Makefile:115: modules] Error 2</pre>

linuxKernel.packages.linux_5_4.nvidia_x11_vulkan_beta_open
<pre>/build/source/kernel-open/nvidia-drm/nvidia-drm-helper.h:510:5: note: each undeclared identifier is reported only once for each function it appears in
  510 |     drm_connector_for_each_possible_encoder(connector, encoder)
      |     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/kernel-open/nvidia-drm/nvidia-drm-connector.c:181:5: note: in expansion of macro 'nv_drm_connector_for_each_possible_encoder'
  181 |     nv_drm_connector_for_each_possible_encoder(connector, encoder) {
      |     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/kernel-open/nvidia-drm/nvidia-drm-connector.c:181:68: error: expected ';' before '{' token
  181 |     nv_drm_connector_for_each_possible_encoder(connector, encoder) {
      |                                                                    ^
/build/source/kernel-open/nvidia-drm/nvidia-drm-connector.c:163:25: warning: unused variable 'encoder' [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-unused-variable-Wunused-variable8;;]
  163 |     struct drm_encoder *encoder;
      |                         ^~~~~~~
make[4]: *** [/nix/store/1jfwss71fyvz6mx4m4zzi296l4jv4496-linux-5.4.294-dev/lib/modules/5.4.294/source/scripts/Makefile.build:262: /build/source/kernel-open/nvidia-drm/nvidia-drm-connector.o] Error 1
make[4]: *** Waiting for unfinished jobs....
make[3]: *** [/nix/store/1jfwss71fyvz6mx4m4zzi296l4jv4496-linux-5.4.294-dev/lib/modules/5.4.294/source/Makefile:1770: /build/source/kernel-open] Error 2
make[2]: *** [Makefile:186: sub-make] Error 2
make[2]: Leaving directory '/nix/store/1jfwss71fyvz6mx4m4zzi296l4jv4496-linux-5.4.294-dev/lib/modules/5.4.294/source'
make[1]: *** [Makefile:115: modules] Error 2
make[1]: Leaving directory '/build/source/kernel-open'
make: *** [Makefile:59: modules] Error 2</pre>
