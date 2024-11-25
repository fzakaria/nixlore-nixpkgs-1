From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] typespec: init at 0.64.0
Date: Mon, 25 Nov 2024 15:03:34 +0000
Message-ID: <359016.rc1856773905@nixpkgs.nixlore.dev>
In-Reply-To: <359016.patch.0e80b9af0ff2@nixpkgs.nixlore.dev>
References: <359016@nixpkgs.nixlore.dev> <359016.patch.0e80b9af0ff2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359016#discussion_r1856773905
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typespec/package.nix b/pkgs/by-name/ty/typespec/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +  fetchFromGitHub,
> +  lib,
> +  makeWrapper,
> +  nodejs,
> +  pnpm,
> +  stdenvNoCC,
> +  testers,
> +  typespec,

`lib` is customarily the first argument, and `stdenv(NoCC)` second
```suggestion
  lib,
  stdenvNoCC,
  fetchFromGitHub,
  makeWrapper,
  nodejs,
  pnpm,
  testers,
```
