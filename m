From: "DaRacci" <DaRacci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxKernel.packages.linux: black screen/freeze after wake up from hibernate on amdgpu/framework laptop 13
Date: Tue, 24 Jun 2025 02:49:34 +0000
Message-ID: <413932.c2998597551@nixpkgs.nixlore.dev>
In-Reply-To: <413932@nixpkgs.nixlore.dev>
References: <413932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413932#issuecomment-2998597551
X-GitHub-Login: DaRacci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm unsure if its this same issue but since updating I have been unable to get my iGPU (9950x3d) to output an image immediately after boot, its floods the logs with these two messages.
```
amdgpu 0000:74:00.0: [drm] *ERROR* dc_dmub_srv_log_diagnostic_data: DMCUB error - collecting diagnostic data
[drm:parse_hdmi_amd_vsdb [amdgpu]] *ERROR* EDID CEA parser failed
```

For reference this was on the unstable branch moving from commit https://github.com/NixOS/nixpkgs/commit/3e3afe5 to 08f22084e6085d19bcfb4be30d1ca76ecb96fe54
