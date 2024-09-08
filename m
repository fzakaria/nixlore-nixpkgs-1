From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] amdgpu: add kernelModule.patches option
Date: Sun, 08 Sep 2024 05:50:29 +0000
Message-ID: <321663.rc1749089423@nixpkgs.nixlore.dev>
In-Reply-To: <321663.rc1649641594@nixpkgs.nixlore.dev>
References: <321663@nixpkgs.nixlore.dev> <321663.rc1649641594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321663#discussion_r1749089423
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/amdgpu-kernel-module.nix b/nixos/modules/services/hardware/amdgpu-kernel-module.nix
> @@ -0,0 +1,42 @@
> +# TODO there should probably be a generic mechanism to patch any in-kernel module like this

Also, the initial goal of this, that being the capability issues, should really be fixed somewhere at a higher level (possibly in bwrap itself even?)
