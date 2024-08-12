From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nvidia: softdep on nvidia-uvm fails with the open driver (breaks CUDA)
Date: Mon, 12 Aug 2024 17:11:34 +0000
Message-ID: <334180.c2284528812@nixpkgs.nixlore.dev>
In-Reply-To: <334180@nixpkgs.nixlore.dev>
References: <334180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334180#issuecomment-2284528812
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we can start by choosing between `softdep` and eager `boot.kernelModules` based on `hardware.nvidia.open` since, I think, the workflow in https://github.com/NixOS/nixpkgs/pull/267335 concerns the proprietary driver. Then we'll need somebody to confirm whether eager-loading works correctly with the opensource driver on Azure
