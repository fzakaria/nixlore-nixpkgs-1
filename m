From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CDI: Add `mount-nvidia-binaries` and `mount-nvidia-docker-1-directories` options
Date: Sat, 24 Feb 2024 11:04:43 +0000
Message-ID: <290979.rc1501403137@nixpkgs.nixlore.dev>
In-Reply-To: <290979.patch.471ff2c33c99@nixpkgs.nixlore.dev>
References: <290979@nixpkgs.nixlore.dev> <290979.patch.471ff2c33c99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290979#discussion_r1501403137
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/nvidia-container-toolkit-cdi-generator/cdi-generate.nix b/nixos/modules/services/hardware/nvidia-container-toolkit-cdi-generator/cdi-generate.nix

> > What I'm thinking is, and this concerns the /usr/bin and /usr/lib paths from the original PR, we could add options like cdi.dynamic.nvidia.mount-usr-local, mount-usr-bin, etc. I'd set them to false by default
> 
> Would you mind if we discuss that at #290609? I would like to discuss that a bit more in detail and understand better what you mean by that.

Actually, I'd prefer to contain this discussion to a thread, so we can attach it to this PR and link it elsewhere
