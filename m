From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jumper: init at 0-unstable-2024-08-26
Date: Mon, 26 Aug 2024 15:20:14 +0000
Message-ID: <337490.rc1731411860@nixpkgs.nixlore.dev>
In-Reply-To: <337490.patch.199acd6d8c62@nixpkgs.nixlore.dev>
References: <337490@nixpkgs.nixlore.dev> <337490.patch.199acd6d8c62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337490#discussion_r1731411860
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ju/jumper/package.nix b/pkgs/by-name/ju/jumper/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  stdenv,
> +  fetchFromGitHub,
> +  pkgs,
> +  lib,
> +}:
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "jumper";
> +  version = "v0"; # what should I put here? No version found anywhere

```suggestion
  version = "0-unstable-date-of-commit";
```

See [`pkgs/README.md`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming)
