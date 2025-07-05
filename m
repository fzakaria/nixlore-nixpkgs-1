From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cxt: init at 0.1.0
Date: Sat, 05 Jul 2025 21:24:31 +0000
Message-ID: <422547.rc2187752665@nixpkgs.nixlore.dev>
In-Reply-To: <422547.patch.2971867d20e0@nixpkgs.nixlore.dev>
References: <422547@nixpkgs.nixlore.dev> <422547.patch.2971867d20e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422547#discussion_r2187752665
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cx/cxt/package.nix b/pkgs/by-name/cx/cxt/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  lib,
> +  rustPlatform,
> +  fetchFromGitHub,
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "cxt";
> +  version = "0.1.0";

```suggestion
  version = "0.1.1";
```
is the most up to date version
