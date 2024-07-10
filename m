From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ente-web: init at 0.9.5
Date: Wed, 10 Jul 2024 07:53:45 +0000
Message-ID: <325824.rc1671800617@nixpkgs.nixlore.dev>
In-Reply-To: <325824.rc1671710621@nixpkgs.nixlore.dev>
References: <325824@nixpkgs.nixlore.dev> <325824.rc1671710621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325824#discussion_r1671800617
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/ente-web/package.nix b/pkgs/by-name/en/ente-web/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +, yarnConfigHook
> +, yarnBuildHook
> +
> +}: stdenv.mkDerivation (finalAttrs: rec {
> +
> +
> +  pname = "ente-web";
> +  version = "photos-v0.9.5";

> I will change the version attribute to just the digits for ente-web and submit a separate PR for museum

You can add a commit for `museum` here too - it will be easier to review it that way.
