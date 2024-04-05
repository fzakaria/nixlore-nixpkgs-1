From: "Tochiaha" <Tochiaha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ophcrack-cli: init at 3.8.0
Date: Fri, 05 Apr 2024 01:20:59 +0000
Message-ID: <290113.rc1552653099@nixpkgs.nixlore.dev>
In-Reply-To: <290113.rc1552347367@nixpkgs.nixlore.dev>
References: <290113@nixpkgs.nixlore.dev> <290113.rc1552347367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290113#discussion_r1552653099
X-GitHub-Login: Tochiaha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/ophcrack-cli/package.nix b/pkgs/by-name/op/ophcrack-cli/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +, zlib
> +, openssl
> +, freetype
> +, gcc
> +, expat
> +}:
> +
> +stdenvNoCC.mkDerivation rec {

no particular reason. i just changed it to stdenv now.
for ophcrack gui #290496
