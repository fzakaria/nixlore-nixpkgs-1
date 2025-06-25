From: "Pablo1107" <Pablo1107@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] firefox-mobile: update and refactor
Date: Wed, 25 Jun 2025 15:54:07 +0000
Message-ID: <418920.rc2167067557@nixpkgs.nixlore.dev>
In-Reply-To: <418920.rc2164595719@nixpkgs.nixlore.dev>
References: <418920@nixpkgs.nixlore.dev> <418920.rc2164595719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418920#discussion_r2167067557
X-GitHub-Login: Pablo1107
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/mobile-config.nix b/pkgs/applications/networking/browsers/firefox/mobile-config.nix
> @@ -9,111 +9,43 @@ let
>    pkg = fetchFromGitLab {
>      owner = "postmarketOS";
>      repo = "mobile-config-firefox";
> -    rev = "ff2f07873f4ebc6e220da0e9b9f04c69f451edda";
> -    sha256 = "sha256-8wRz8corz00+0qROMiOmZAddM4tjfmE91bx0+P8JNx4=";
> +    rev = "3fbea365e9ea7bcd317d5d4ef7723f994bbdc381";

I grabbed the last commit from master. But we can use that tag instead.
