From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terminal-toys: init at 0.5.0
Date: Fri, 04 Jul 2025 07:39:06 +0000
Message-ID: <391139.rc2184637759@nixpkgs.nixlore.dev>
In-Reply-To: <391139.rc2184580650@nixpkgs.nixlore.dev>
References: <391139@nixpkgs.nixlore.dev> <391139.rc2184580650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391139#discussion_r2184637759
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/terminal-toys/package.nix b/pkgs/by-name/te/terminal-toys/package.nix
> @@ -0,0 +1,29 @@
> +{
> +  lib,
> +  rustPlatform,
> +  fetchFromGitHub,
> +}:
> +
> +rustPlatform.buildRustPackage rec {

It looks like `rec` can't be removed or else `tag = "v${version}";` would cause an error.
