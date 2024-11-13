From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] anyrun: mark darwin unsupported
Date: Wed, 13 Nov 2024 01:39:24 +0000
Message-ID: <355557.rc1839191836@nixpkgs.nixlore.dev>
In-Reply-To: <355557.rc1839106119@nixpkgs.nixlore.dev>
References: <355557@nixpkgs.nixlore.dev> <355557.rc1839106119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355557#discussion_r1839191836
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autoraise/package.nix b/pkgs/by-name/au/autoraise/package.nix
> @@ -44,6 +44,7 @@ stdenv.mkDerivation rec {
>      license = lib.licenses.gpl3Only;
>      maintainers = with lib.maintainers; [ nickhu ];
>      mainProgram = "autoraise";
> -    platforms = lib.platforms.darwin;
> +    # platforms = lib.platforms.darwin;

Ah, I thought that the two directives would conflict. Fixed now
