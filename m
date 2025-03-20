From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa: graphical issues after bump
Date: Thu, 20 Mar 2025 07:52:01 +0000
Message-ID: <391482.c2739489487@nixpkgs.nixlore.dev>
In-Reply-To: <391482@nixpkgs.nixlore.dev>
References: <391482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391482#issuecomment-2739489487
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also disabling radeon kernel module makes the iGPU use amdgpu which seem to work.

> What GPU is this actually on?

```console
00:01.0 VGA compatible controller: Advanced Micro Devices, Inc. [AMD/ATI] Kaveri [Radeon R6/R7 Graphics]
	Subsystem: Lenovo Z50-75
	Kernel driver in use: amdgpu
	Kernel modules: radeon, amdgpu
01:00.0 Display controller: Advanced Micro Devices, Inc. [AMD/ATI] Jet PRO [Radeon R5 M230 / R7 M260DX / Radeon 520/610 Mobile]
	Subsystem: Lenovo Z50-75 Radeon R7 M260DX
	Kernel driver in use: amdgpu
	Kernel modules: radeon, amdgpu
```
