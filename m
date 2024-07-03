From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixfmt: unstable-2024-05-28 -> unstable-2024-07-03
Date: Wed, 03 Jul 2024 02:10:33 +0000
Message-ID: <324192.rc1663384565@nixpkgs.nixlore.dev>
In-Reply-To: <324192.patch.72ae7e0c8aa6@nixpkgs.nixlore.dev>
References: <324192@nixpkgs.nixlore.dev> <324192.patch.72ae7e0c8aa6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324192#discussion_r1663384565
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixfmt-rfc-style/generated-package.nix b/pkgs/by-name/ni/nixfmt-rfc-style/generated-package.nix
> @@ -22,7 +22,7 @@ mkDerivation {
>    ];
>    jailbreak = true;
>    homepage = "https://github.com/NixOS/nixfmt";
> -  description = "Opinionated formatter for Nix";
> +  description = "An opinionated formatter for Nix";

The reason this was removed was due to https://github.com/NixOS/nixpkgs/tree/master/pkgs#meta-attributes:

> `meta.description` must ... [n]ot start with the definite or an indefinite article
