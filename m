From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ente-web: init at 0.9.5
Date: Wed, 10 Jul 2024 07:50:14 +0000
Message-ID: <325824.rc1671795523@nixpkgs.nixlore.dev>
In-Reply-To: <325824.rc1671710621@nixpkgs.nixlore.dev>
References: <325824@nixpkgs.nixlore.dev> <325824.rc1671710621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325824#discussion_r1671795523
X-GitHub-Login: pinpox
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

> That's what I thought as well, but what confuses me is that you used the same tag for both the museum package and for this package...

That is correct I think. The `photos` tags is for both backend (museum) and fronend (ente-web) as far as I can tell. The other tags are `auth` (different software) and `cli` for the command-line tool.

I will change the version attribute to just the digits for ente-web and submit a separate PR for museum
