From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gemini-cli-nightly: init at 0.1.9-unstable-2025-07-08
Date: Tue, 08 Jul 2025 15:10:17 +0000
Message-ID: <423498.rc2192792475@nixpkgs.nixlore.dev>
In-Reply-To: <423498.patch.8b5ecc954604@nixpkgs.nixlore.dev>
References: <423498@nixpkgs.nixlore.dev> <423498.patch.8b5ecc954604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423498#discussion_r2192792475
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gemini-cli-nightly/package.nix b/pkgs/by-name/ge/gemini-cli-nightly/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +  prefetch-npm-deps,
> +  gitUpdater,
> +  ...
> +}:
> +
> +buildNpmPackage (finalAttrs: {
> +  pname = "gemini-cli";
> +  version = "0.1.9-nightly.250708.137ffec3";

The convention is to use `-unstable-YYYY-MM-DD` suffix: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning
