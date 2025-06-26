From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove maintainers with deleted GitHub accounts
Date: Thu, 26 Jun 2025 14:05:22 +0000
Message-ID: <418024.rc2169161121@nixpkgs.nixlore.dev>
In-Reply-To: <418024.rc2169058404@nixpkgs.nixlore.dev>
References: <418024@nixpkgs.nixlore.dev> <418024.rc2169058404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418024#discussion_r2169161121
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chsrc/package.nix b/pkgs/by-name/ch/chsrc/package.nix
> @@ -37,7 +37,6 @@ stdenv.mkDerivation (finalAttrs: {
>        gpl3Plus
>        mit
>      ];
> -    maintainers = with lib.maintainers; [ cryo ];

OK, done.
