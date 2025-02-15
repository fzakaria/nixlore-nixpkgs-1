From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elm-land: Rewrite and migrate from elmPackages to pkgs/by-name
Date: Sat, 15 Feb 2025 19:10:34 +0000
Message-ID: <382369.rc1957176314@nixpkgs.nixlore.dev>
In-Reply-To: <382369.rc1957176077@nixpkgs.nixlore.dev>
References: <382369@nixpkgs.nixlore.dev> <382369.rc1957176077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382369#discussion_r1957176314
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/elm-land/package.nix b/pkgs/by-name/el/elm-land/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +, fetchFromGitHub
> +, elmPackages
> +, versionCheckHook
> +, writeShellScript
> +, nix-update
> +, elm2nix
> +, nixfmt-rfc-style
> +}:

I just use nixfmt because it's required now for CI to pass
