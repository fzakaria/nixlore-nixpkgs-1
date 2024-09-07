From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] amdgpu: add kernelModule.patches option
Date: Sat, 07 Sep 2024 23:07:24 +0000
Message-ID: <321663.rc1748996204@nixpkgs.nixlore.dev>
In-Reply-To: <321663.rc1649641594@nixpkgs.nixlore.dev>
References: <321663@nixpkgs.nixlore.dev> <321663.rc1649641594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321663#discussion_r1748996204
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/amdgpu-kernel-module.nix b/nixos/modules/services/hardware/amdgpu-kernel-module.nix
> @@ -0,0 +1,42 @@
> +# TODO there should probably be a generic mechanism to patch any in-kernel module like this

Building a good interface here would be hard as some modules that are conceptually one unit may be constituted of multiple individual module files.

That's at least part of the reason why I limited my work to AMDGPU first. I'd prefer if we just merged this as iteration 1 and came up with a good design for a generic mechanism in iteration 2.

I know it's hard but we need to put a limit on our perfectionism sometimes ;)

@K900 could you share your doubts about "setting this precedent"?
