From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python311Packages.{jax,jaxlib,jaxlib-bin}: 0.4.24 -> 0.4.28
Date: Wed, 10 Apr 2024 20:59:20 +0000
Message-ID: <291705.rc1560048895@nixpkgs.nixlore.dev>
In-Reply-To: <291705.patch.6d585139fb73@nixpkgs.nixlore.dev>
References: <291705@nixpkgs.nixlore.dev> <291705.patch.6d585139fb73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291705#discussion_r1560048895
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/default.nix b/pkgs/development/python-modules/jaxlib/default.nix
> @@ -181,19 +181,10 @@ let
> [...]
> -      # Resolves "could not convert ‘result’ from ‘SmallVector<[...],6>’ to
> -      # ‘SmallVector<[...],4>’" compilation error. See https://github.com/google/jax/issues/19814#issuecomment-1945141259.
> -      (fetchpatch {
> -        url = "https://github.com/openxla/xla/commit/7a614cd346594fc7ea2fe75570c9c53a4a444f60.patch";
> -        hash = "sha256-RtuQTH8wzNiJcOtISLhf+gMlH1gg8hekvxEB+4wX6BM=";
> -      })
> -    ];
> -

woohoo!
