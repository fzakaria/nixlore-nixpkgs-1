From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbdev: init at 2024-12-13
Date: Sat, 14 Dec 2024 06:03:18 +0000
Message-ID: <334750.rc1884836520@nixpkgs.nixlore.dev>
In-Reply-To: <334750.patch.cf54be2753cd@nixpkgs.nixlore.dev>
References: <334750@nixpkgs.nixlore.dev> <334750.patch.cf54be2753cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334750#discussion_r1884836520
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/db/dbdev/package.nix b/pkgs/by-name/db/dbdev/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  pkg-config,
> +  rustPlatform,
> +  stdenv,
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "dbdev";
> +  version = "2024-12-13";

```suggestion
  version = "0.1.6-unstable-2024-12-13";
```
Standard scheme for pre-release packaging.

LGTM otherwise
