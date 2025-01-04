From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xgen: init at 0-unstable-2023-07-02
Date: Sat, 04 Jan 2025 17:16:48 +0000
Message-ID: <313991.rc1903127967@nixpkgs.nixlore.dev>
In-Reply-To: <313991.patch.62d4e3b7e847@nixpkgs.nixlore.dev>
References: <313991@nixpkgs.nixlore.dev> <313991.patch.62d4e3b7e847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313991#discussion_r1903127967
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xg/xgen/package.nix b/pkgs/by-name/xg/xgen/package.nix
> @@ -0,0 +1,28 @@
> +{ lib, buildGoModule, fetchFromGitHub }:
> +
> +
> +buildGoModule rec {

```suggestion
{ lib, buildGoModule, fetchFromGitHub }:

buildGoModule rec {
```

Might need a `nixfmt` run, not sure.
