From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mu: 1.10.8 -> 1.12.0
Date: Mon, 26 Feb 2024 13:51:16 +0000
Message-ID: <291173.rc1502648049@nixpkgs.nixlore.dev>
In-Reply-To: <291173.patch.cde7a8acb2ea@nixpkgs.nixlore.dev>
References: <291173@nixpkgs.nixlore.dev> <291173.patch.cde7a8acb2ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291173#discussion_r1502648049
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cld2/package.nix b/pkgs/by-name/cl/cld2/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +      url = "https://github.com/CLD2Owners/cld2/pull/65/commits/9cfac02c2ac7802ab7079560b38a474473c45f51.patch";
> +      hash = "sha256-uOjmUk8kMFl+wED44ErXoLRyblhgDwFx9K1Wj65Omh8=";
> +    })
> +  ];
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  meta = {

No `with lib;` ?
