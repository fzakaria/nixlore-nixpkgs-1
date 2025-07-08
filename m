From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.nvidiaPackages.vulkan_beta: 570.123.18 -> 570.123.19
Date: Tue, 08 Jul 2025 16:47:32 +0000
Message-ID: <423528.c3049642018@nixpkgs.nixlore.dev>
In-Reply-To: <423528@nixpkgs.nixlore.dev>
References: <423528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423528#issuecomment-3049642018
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 423528 --extra-nixpkgs-config '{ nvidia.acceptLicense = true; }' --checkout commit`
Commit: `a4dde87093e42a4bde9cd7fedd89eabf82e871e3`

---
### `x86_64-linux`

  :fast_forward: 35 packages marked as broken and skipped:

- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_6_15.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_6_15.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_6_15.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_6_15.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_6_15.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_latest_libre.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_latest_libre.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_latest_libre.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_latest_libre.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_latest_libre.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_lqx.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_lqx.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_lqx.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_lqx.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_lqx.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_xanmod_stable.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_xanmod_stable.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_xanmod_stable.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_xanmod_stable.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_xanmod_stable.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_zen.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_zen.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_zen.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_zen.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_zen.nvidia_x11_vulkan_beta_open

  :x: 5 packages failed to build:

- linuxKernel.packages.linux_5_4.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_5_4.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_5_4.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_5_4.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_5_4.nvidia_x11_vulkan_beta_open

  :white_check_mark: 61 packages built:

- linuxKernel.packages.linux_5_10.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_5_10.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_5_10.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_5_10.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_5_10.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_5_15.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_5_15.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_5_15.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_5_15.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_5_15.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_6_1.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_6_1.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_6_1.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_6_1.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_6_1.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_6_12.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_6_12.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_6_12.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_6_12.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_6_12.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_hardened.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_vulkan_beta)
- linuxKernel.packages.linux_hardened.nvidia_x11_vulkan_beta.bin (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_vulkan_beta.bin)
- linuxKernel.packages.linux_hardened.nvidia_x11_vulkan_beta.firmware (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_vulkan_beta.firmware)
- linuxKernel.packages.linux_hardened.nvidia_x11_vulkan_beta.lib32 (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_vulkan_beta.lib32)
- linuxKernel.packages.linux_hardened.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_vulkan_beta_open)
- linuxKernel.packages.linux_6_1_hardened.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_6_1_hardened.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_6_1_hardened.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_6_1_hardened.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_6_1_hardened.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_6_6.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_6_6.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_6_6.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_6_6.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_6_6.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_6_6_hardened.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_6_6_hardened.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_6_6_hardened.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_6_6_hardened.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_6_6_hardened.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_libre.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_libre.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_libre.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_libre.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_libre.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_xanmod.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_xanmod.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_xanmod.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_xanmod.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_xanmod.nvidia_x11_vulkan_beta_open
- nixpkgs-manual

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
/build/kernel/nvidia-drm/nvidia-drm-connector.c:163:25: warning: unused variable 'encoder' [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wno-unused-variable-Wunused-variable8;;]
  163 |     struct drm_encoder *encoder;
      |                         ^~~~~~~
make[3]: *** [/nix/store/qhj32jgj8r72k6virpks29c5iahprpac-linux-5.4.295-dev/lib/modules/5.4.295/source/scripts/Makefile.build:262: /build/kernel/nvidia-drm/nvidia-drm-connector.o] Error 1
make[3]: *** Waiting for unfinished jobs....
make[2]: *** [/nix/store/qhj32jgj8r72k6virpks29c5iahprpac-linux-5.4.295-dev/lib/modules/5.4.295/source/Makefile:1770: /build/kernel] Error 2
make[1]: *** [Makefile:186: sub-make] Error 2
make[1]: Leaving directory '/nix/store/qhj32jgj8r72k6virpks29c5iahprpac-linux-5.4.295-dev/lib/modules/5.4.295/source'
make: *** [Makefile:115: modules] Error 2</pre>

linuxKernel.packages.linux_5_4.nvidia_x11_vulkan_beta_open
<pre>  510 |     drm_connector_for_each_possible_encoder(connector, encoder)
      |     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/kernel-open/nvidia-drm/nvidia-drm-connector.c:181:5: note: in expansion of macro 'nv_drm_connector_for_each_possible_encoder'
  181 |     nv_drm_connector_for_each_possible_encoder(connector, encoder) {
      |     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/kernel-open/nvidia-drm/nvidia-drm-connector.c:181:68: error: expected ';' before '{' token
  181 |     nv_drm_connector_for_each_possible_encoder(connector, encoder) {
      |                                                                    ^
/build/source/kernel-open/nvidia-drm/nvidia-drm-connector.c:163:25: warning: unused variable 'encoder' [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wno-unused-variable-Wunused-variable8;;]
  163 |     struct drm_encoder *encoder;
      |                         ^~~~~~~
  CC [M]  /build/source/kernel-open/nvidia-drm/nvidia-drm-gem-user-memory.o
make[4]: *** [/nix/store/qhj32jgj8r72k6virpks29c5iahprpac-linux-5.4.295-dev/lib/modules/5.4.295/source/scripts/Makefile.build:262: /build/source/kernel-open/nvidia-drm/nvidia-drm-connector.o] Error 1
make[4]: *** Waiting for unfinished jobs....
make[3]: *** [/nix/store/qhj32jgj8r72k6virpks29c5iahprpac-linux-5.4.295-dev/lib/modules/5.4.295/source/Makefile:1770: /build/source/kernel-open] Error 2
make[2]: *** [Makefile:186: sub-make] Error 2
make[2]: Leaving directory '/nix/store/qhj32jgj8r72k6virpks29c5iahprpac-linux-5.4.295-dev/lib/modules/5.4.295/source'
make[1]: *** [Makefile:115: modules] Error 2
make[1]: Leaving directory '/build/source/kernel-open'
make: *** [Makefile:59: modules] Error 2</pre>
