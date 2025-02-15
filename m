From: "r4v3n6101" <r4v3n6101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gzdoom: add darwin support
Date: Sat, 15 Feb 2025 00:17:12 +0000
Message-ID: <382087.rc1956940143@nixpkgs.nixlore.dev>
In-Reply-To: <382087.rc1956885763@nixpkgs.nixlore.dev>
References: <382087@nixpkgs.nixlore.dev> <382087.rc1956885763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382087#discussion_r1956940143
X-GitHub-Login: r4v3n6101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gzdoom/package.nix b/pkgs/by-name/gz/gzdoom/package.nix
> @@ -107,21 +125,4 @@ stdenv.mkDerivation rec {
> [...]
> -    license = lib.licenses.gpl3Plus;
> -    platforms = lib.platforms.linux;
> -    maintainers = with lib.maintainers; [
> -      azahi
> -      lassulus
> -      Gliczy
> -    ];
> -  };

I forgot to place it back when make the initial version of code. Obviously it is better to put it at the bottom not to distract user looks at file
