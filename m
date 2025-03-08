From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxKernel.kernels.linux_lqx: 6.13.5-lqx1 -> 6.13.6-lqx1
Date: Sat, 08 Mar 2025 01:54:18 +0000
Message-ID: <387141.c2707884251@nixpkgs.nixlore.dev>
In-Reply-To: <387141@nixpkgs.nixlore.dev>
References: <387141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387141#issuecomment-2707884251
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ofborg log:

```
  CC [M]  drivers/gpu/drm/amd/amdgpu/../display/dmub/src/dmub_dcn302.o
  CC [M]  drivers/gpu/drm/amd/amdgpu/../display/dmub/src/dmub_dcn303.o
  CC [M]  drivers/gpu/drm/amd/amdgpu/../display/dmub/src/dmub_dcn31.o
  CC [M]  drivers/gpu/drm/amd/amdgpu/../display/dmub/src/dmub_dcn314.o
  CC [M]  drivers/gpu/drm/amd/amdgpu/../display/dmub/src/dmub_dcn315.o
  CC [M]  drivers/gpu/drm/amd/amdgpu/../display/dmub/src/dmub_dcn316.o
  CC [M]  drivers/gpu/drm/amd/amdgpu/../display/dmub/src/dmub_dcn32.o
  CC [M]  drivers/gpu/drm/amd/amdgpu/../display/dmub/src/dmub_dcn35.o
  CC [M]  drivers/gpu/drm/amd/amdgpu/../display/dmub/src/dmub_dcn351.o
  CC [M]  drivers/gpu/drm/amd/amdgpu/../display/dmub/src/dmub_dcn401.o
  CC [M]  drivers/gpu/drm/amd/amdgpu/../display/modules/hdcp/hdcp_ddc.o
  CC [M]  drivers/gpu/drm/amd/amdgpu/../display/modules/hdcp/hdcp_log.o
  CC [M]  drivers/gpu/drm/amd/amdgpu/../display/modules/hdcp/hdcp_psp.o
  CC [M]  drivers/gpu/drm/amd/amdgpu/../display/modules/hdcp/hdcp.o
  CC [M]  drivers/gpu/drm/amd/amdgpu/../display/modules/hdcp/hdcp1_execution.o
  CC [M]  drivers/gpu/drm/amd/amdgpu/../display/modules/hdcp/hdcp1_transition.o
  CC [M]  drivers/gpu/drm/amd/amdgpu/../display/modules/hdcp/hdcp2_execution.o
  CC [M]  drivers/gpu/drm/amd/amdgpu/../display/modules/hdcp/hdcp2_transition.o
  CC [M]  drivers/gpu/drm/amd/amdgpu/amdgpu_isp.o
  CC [M]  drivers/gpu/drm/amd/amdgpu/isp_v4_1_0.o
  CC [M]  drivers/gpu/drm/amd/amdgpu/isp_v4_1_1.o
  LD [M]  drivers/gpu/drm/amd/amdgpu/amdgpu.o
  AR      drivers/gpu/built-in.a
  AR      drivers/built-in.a
make[1]: *** [/build/source/Makefile:1982: .] Error 2
make: *** [/build/source/Makefile:251: __sub-make] Error 2
error: builder for '/nix/store/jpvpb2iacrdcify5355y93a5ahayljc0-linux-lqx-6.13.6.drv' failed with exit code 2;
       last 25 log lines:
       >   CC [M]  drivers/gpu/drm/amd/amdgpu/../display/dmub/src/dmub_dcn303.o
       >   CC [M]  drivers/gpu/drm/amd/amdgpu/../display/dmub/src/dmub_dcn31.o
       >   CC [M]  drivers/gpu/drm/amd/amdgpu/../display/dmub/src/dmub_dcn314.o
       >   CC [M]  drivers/gpu/drm/amd/amdgpu/../display/dmub/src/dmub_dcn315.o
       >   CC [M]  drivers/gpu/drm/amd/amdgpu/../display/dmub/src/dmub_dcn316.o
       >   CC [M]  drivers/gpu/drm/amd/amdgpu/../display/dmub/src/dmub_dcn32.o
       >   CC [M]  drivers/gpu/drm/amd/amdgpu/../display/dmub/src/dmub_dcn35.o
       >   CC [M]  drivers/gpu/drm/amd/amdgpu/../display/dmub/src/dmub_dcn351.o
       >   CC [M]  drivers/gpu/drm/amd/amdgpu/../display/dmub/src/dmub_dcn401.o
       >   CC [M]  drivers/gpu/drm/amd/amdgpu/../display/modules/hdcp/hdcp_ddc.o
       >   CC [M]  drivers/gpu/drm/amd/amdgpu/../display/modules/hdcp/hdcp_log.o
       >   CC [M]  drivers/gpu/drm/amd/amdgpu/../display/modules/hdcp/hdcp_psp.o
       >   CC [M]  drivers/gpu/drm/amd/amdgpu/../display/modules/hdcp/hdcp.o
       >   CC [M]  drivers/gpu/drm/amd/amdgpu/../display/modules/hdcp/hdcp1_execution.o
       >   CC [M]  drivers/gpu/drm/amd/amdgpu/../display/modules/hdcp/hdcp1_transition.o
       >   CC [M]  drivers/gpu/drm/amd/amdgpu/../display/modules/hdcp/hdcp2_execution.o
       >   CC [M]  drivers/gpu/drm/amd/amdgpu/../display/modules/hdcp/hdcp2_transition.o
       >   CC [M]  drivers/gpu/drm/amd/amdgpu/amdgpu_isp.o
       >   CC [M]  drivers/gpu/drm/amd/amdgpu/isp_v4_1_0.o
       >   CC [M]  drivers/gpu/drm/amd/amdgpu/isp_v4_1_1.o
       >   LD [M]  drivers/gpu/drm/amd/amdgpu/amdgpu.o
       >   AR      drivers/gpu/built-in.a
       >   AR      drivers/built-in.a
       > make[1]: *** [/build/source/Makefile:1982: .] Error 2
       > make: *** [/build/source/Makefile:251: __sub-make] Error 2
       For full logs, run 'nix log /nix/store/jpvpb2iacrdcify5355y93a5ahayljc0-linux-lqx-6.13.6.drv'.
error: 1 dependencies of derivation '/nix/store/yavik3c707bya6s43357fhcbp0dk2xaa-linux-lqx-6.13.6-modules.drv' failed to build
error: 1 dependencies of derivation '/nix/store/z4hj1byx2srs1aykz2jrpz5jx13yi1iz-linux-lqx-6.13.6-modules-shrunk.drv' failed to build
error: 1 dependencies of derivation '/nix/store/y608grxww04966rrrikzjcpm2909am2j-initrd-linux-lqx-6.13.6.drv' failed to build
error: 2 dependencies of derivation '/nix/store/bj4hq1gd59hbk2s2mabrg246plyadj4q-boot.json.drv' failed to build
error: 4 dependencies of derivation '/nix/store/d0i4kicbaxzhpgg600ya0mkwlm8bbxra-nixos-system-machine-test.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5zqiwwfbb0mj7vas9miplkjwj5f9ljvz-closure-info.drv' failed to build
error: 3 dependencies of derivation '/nix/store/jq95aqnlraq2v92cc9381853shg16lj5-run-nixos-vm.drv' failed to build
error: 2 dependencies of derivation '/nix/store/66apqammprmxraysqzgw0fpyzc39qsx6-nixos-vm.drv' failed to build
error: 1 dependencies of derivation '/nix/store/b4zkcm28jbqh12xm1sb73sjaf6qd51gy-nixos-test-driver-kernel-6.13.6.drv' failed to build
error: 1 dependencies of derivation '/nix/store/h901wsywdbnmxn4bbgk7n4v4h4pxy6wb-vm-test-run-kernel-6.13.6.drv' failed to build
error: build of '/nix/store/h901wsywdbnmxn4bbgk7n4v4h4pxy6wb-vm-test-run-kernel-6.13.6.drv', '/nix/store/jpvpb2iacrdcify5355y93a5ahayljc0-linux-lqx-6.13.6.drv' failed
```
