From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages.psysh: fix build
Date: Mon, 23 Sep 2024 16:23:27 +0000
Message-ID: <343997.rc1771754086@nixpkgs.nixlore.dev>
In-Reply-To: <343997.patch.68c596390a59@nixpkgs.nixlore.dev>
References: <343997@nixpkgs.nixlore.dev> <343997.patch.68c596390a59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343997#discussion_r1771754086
X-GitHub-Login: Ma27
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

I still don't understand how the composer builder can mess up the hash of a `fetchurl`. I still think we should double-check what the hash change here has caused.
