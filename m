From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bicpl: unstable-2020-10-15 -> unstable-2023-01-19
Date: Mon, 13 May 2024 15:44:24 +0000
Message-ID: <311264.rc1598689866@nixpkgs.nixlore.dev>
In-Reply-To: <311264.patch.9ed8eec34677@nixpkgs.nixlore.dev>
References: <311264@nixpkgs.nixlore.dev> <311264.patch.9ed8eec34677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311264#discussion_r1598689866
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/biology/bicpl/default.nix b/pkgs/development/libraries/science/biology/bicpl/default.nix
> @@ -1,19 +1,38 @@
> [...]
>  
> +  patches = [
> +    # fixes build by including missing time.h header
> +    (fetchpatch {
> +      url = "https://github.com/RaghavSood/bicpl/commit/3def4acd6bae61ff7a930ef8422ad920690382a6.patch";
> +      hash = "sha256-VdAKuLWTZY7JriK1rexIiuj8y5ToaSEJ5Y+BbnfdYnI=";
> +    })
> +  ];

Actual fix, rest is just formatting
