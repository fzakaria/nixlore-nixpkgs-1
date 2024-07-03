From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixfmt: unstable-2024-05-28 -> unstable-2024-07-03
Date: Wed, 03 Jul 2024 02:48:30 +0000
Message-ID: <324192.rc1663405759@nixpkgs.nixlore.dev>
In-Reply-To: <324192.rc1663384565@nixpkgs.nixlore.dev>
References: <324192@nixpkgs.nixlore.dev> <324192.rc1663384565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324192#discussion_r1663405759
X-GitHub-Login: infinisil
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

Ahh, that makes sense now, thanks! I updated it here and made a PR so it gets generated properly going forward: https://github.com/NixOS/nixfmt/pull/213
