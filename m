From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxKernel.kernels.linux_lqx: 6.13.5-lqx1 -> 6.13.6-lqx1
Date: Wed, 05 Mar 2025 05:04:57 +0000
Message-ID: <387141.c2699850546@nixpkgs.nixlore.dev>
In-Reply-To: <387141@nixpkgs.nixlore.dev>
References: <387141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387141#issuecomment-2699850546
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Log from Ofborg.

```log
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
       >   AR      built-in.a
       >   AR      vmlinux.a
       >   LD      vmlinux.o
       >   OBJCOPY modules.builtin.modinfo
       >   GEN     modules.builtin
       >   MODPOST Module.symvers
       > ERROR: modpost: "preempt_model_lazy" [arch/x86/kvm/kvm.ko] undefined!
       > ERROR: modpost: "preempt_model_lazy" [fs/jbd2/jbd2.ko] undefined!
       > ERROR: modpost: "preempt_model_lazy" [fs/btrfs/btrfs.ko] undefined!
       > make[2]: *** [../scripts/Makefile.modpost:145: Module.symvers] Error 1
       > make[1]: *** [/build/source/Makefile:1932: modpost] Error 2
       > make: *** [/build/source/Makefile:251: __sub-make] Error 2
```
