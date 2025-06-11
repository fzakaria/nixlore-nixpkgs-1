From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dfx: init at 0.27.0
Date: Wed, 11 Jun 2025 00:53:16 +0000
Message-ID: <415275.rc2138978013@nixpkgs.nixlore.dev>
In-Reply-To: <415275.rc2138247503@nixpkgs.nixlore.dev>
References: <415275@nixpkgs.nixlore.dev> <415275.rc2138247503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415275#discussion_r2138978013
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/df/dfx/package.nix b/pkgs/by-name/df/dfx/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  cmake,
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "dfx";
> +  version = "0.27.0";
> +
> +  src = fetchFromGitHub {

Nah, just cleaner, a pattern for rust software and in this case since the github repo is a workspace its a little easier. But it doesn't really matter all that much no
