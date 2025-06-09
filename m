From: "bashfulrobot" <bashfulrobot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxKernel.packages.linux: black screen/freeze after wake up from hibernate on amdgpu/framework laptop 13
Date: Mon, 09 Jun 2025 22:42:54 +0000
Message-ID: <413932.c2957203305@nixpkgs.nixlore.dev>
In-Reply-To: <413932@nixpkgs.nixlore.dev>
References: <413932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413932#issuecomment-2957203305
X-GitHub-Login: bashfulrobot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I too just ran into this. I had been getting all kinds of resume issues (and locks). I'm reverting to 24.11 to give things a bit of time before I go back to 25.05. And 6800xt for reference.
> 
> your lockup issue: https://gitlab.freedesktop.org/drm/amd/-/issues/4238
> 
> Patch to revert the change: https://gitlab.com/fazzi/nixohess/-/tree/main/modules/hardware/gpu/amdgpu?ref_type=heads

Great information! I will likely wait until this is released in 25.05 before I try again.
