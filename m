From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-scripts: add bash to inputs
Date: Fri, 06 Dec 2024 16:19:46 +0000
Message-ID: <361870.rc1873650394@nixpkgs.nixlore.dev>
In-Reply-To: <361870.patch.0eb2a979033e@nixpkgs.nixlore.dev>
References: <361870@nixpkgs.nixlore.dev> <361870.patch.0eb2a979033e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361870#discussion_r1873650394
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix-prefetch-scripts/default.nix b/pkgs/tools/package-management/nix-prefetch-scripts/default.nix
> @@ -1,12 +1,13 @@
>  { lib, stdenv, makeWrapper, buildEnv
> -, breezy, coreutils, cvs, findutils, gawk, git, git-lfs, gnused, mercurial, nix, subversion
> +, bash, breezy, coreutils, cvs, findutils, gawk, git, git-lfs, gnused, mercurial, nix, subversion
>  }:
>  
>  let mkPrefetchScript = tool: src: deps:
>    stdenv.mkDerivation {
>      name = "nix-prefetch-${tool}";

```suggestion

  strictDeps = true;
```
