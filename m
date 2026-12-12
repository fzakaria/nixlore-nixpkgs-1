From: "preiter93" <preiter93@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wireman: init at 0.6.0
Date: Sat, 12 Dec 2026 06:58:06 +0000
Message-ID: <598363.rc4897420324@nixpkgs.nixlore.dev>
In-Reply-To: <598363.rc4882456195@nixpkgs.nixlore.dev>
References: <598363@nixpkgs.nixlore.dev> <598363.rc4882456195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598363#discussion_r4897420324
X-GitHub-Login: preiter93
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wireman/package.nix b/pkgs/by-name/wi/wireman/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  nix-update-script,
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "wireman";
> +  version = "0.6.0";
> +
> +  __structuredAttrs = true;

thx @evanwporter fixed
