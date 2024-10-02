From: "momeemt" <momeemt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] almo: init at 0.9.5-alpha
Date: Wed, 02 Oct 2024 08:36:32 +0000
Message-ID: <343864.rc1784046363@nixpkgs.nixlore.dev>
In-Reply-To: <343864.rc1783472619@nixpkgs.nixlore.dev>
References: <343864@nixpkgs.nixlore.dev> <343864.rc1783472619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343864#discussion_r1784046363
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/almo/package.nix b/pkgs/by-name/al/almo/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  lib,
> +  fetchFromGitHub,
> +  stdenv,
> +  gcc,
> +  python312Packages,
> +}:
> +let
> +  version = "v0.9.5-alpha";

Thank you, I have fixed what you pointed out.
