From: "bobthecow" <bobthecow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] PHP packages & extensions ZHF
Date: Fri, 01 Nov 2024 20:14:46 +0000
Message-ID: <352945.rc1826257225@nixpkgs.nixlore.dev>
In-Reply-To: <352945.rc1826153274@nixpkgs.nixlore.dev>
References: <352945@nixpkgs.nixlore.dev> <352945.rc1826153274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352945#discussion_r1826257225
X-GitHub-Login: bobthecow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/psysh/default.nix b/pkgs/development/php-packages/psysh/default.nix
> @@ -19,7 +19,7 @@ let
>    composerLock = fetchurl {
>      name = "composer.lock";
>      url = "https://github.com/bobthecow/psysh/releases/download/v${version}/composer-v${version}.lock";
> -    hash = "sha256-ur6mzla3uXeFL6aEHAPdpxGdvcgzOgTLW/CKPbNqeCg=";
> +    hash = "sha256-PQDWShzvTY8yF+OUPVJAV0HMx0/KnA03TDhZUM7ppXw=";

To my knowledge I've never force pushed a tag.
