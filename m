From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ren-find: init at 0-unstable-2024-01-11
Date: Mon, 11 Mar 2024 02:16:19 +0000
Message-ID: <294894.rc1519070157@nixpkgs.nixlore.dev>
In-Reply-To: <294894.patch.69cf89d97edd@nixpkgs.nixlore.dev>
References: <294894@nixpkgs.nixlore.dev> <294894.patch.69cf89d97edd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294894#discussion_r1519070157
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/ren-find/package.nix b/pkgs/by-name/re/ren-find/package.nix
> @@ -0,0 +1,26 @@
> +{ lib
> +, rustPlatform
> +, fetchFromGitHub
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "ren-find";
> +  version = "unstable-2024-01-11";

```suggestion
  version = "0-unstable-2024-01-11";
```

version should start with a digit.
