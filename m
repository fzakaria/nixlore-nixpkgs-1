From: "ViZiD" <ViZiD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.attacut: init at 1.1.0-dev
Date: Fri, 03 May 2024 13:08:35 +0000
Message-ID: <307542.rc1589177883@nixpkgs.nixlore.dev>
In-Reply-To: <307542.rc1588606316@nixpkgs.nixlore.dev>
References: <307542@nixpkgs.nixlore.dev> <307542.rc1588606316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307542#discussion_r1589177883
X-GitHub-Login: ViZiD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/attacut/default.nix b/pkgs/development/python-modules/attacut/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +      url = "https://github.com/PyThaiNLP/attacut/commit/c3d430ae42bbf22b000da449c6f045b78442f88e.patch";
> +      hash = "sha256-iVkW50bdSVKZLq/lOcgrfk7gVDmZzqJb6gybMnm2Gw0=";
> +    })
> +    (fetchpatch {
> +      name = "fix-nptyping-deprecated-array.patch";
> +      url = "https://github.com/PyThaiNLP/attacut/commit/a707297b3f08a015d32d8ac241aa8cb11128cbd4.patch";
> +      hash = "sha256-pIVxwitYM+7+6c2236R7GTnkgXKPVtK/SkdhGw+1Gb4=";
> +    })

@natsukium ok, i remove no more need nptyping module with sed...
