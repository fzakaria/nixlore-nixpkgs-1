From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doomsday-engine: init at 2.3.1, doomsday-engine_3: init at 3.0-unstable-2024-01-23
Date: Wed, 12 Jun 2024 01:13:16 +0000
Message-ID: <318552.rc1635654594@nixpkgs.nixlore.dev>
In-Reply-To: <318552.r2111705349@nixpkgs.nixlore.dev>
References: <318552@nixpkgs.nixlore.dev> <318552.r2111705349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318552#discussion_r1635654594
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/doomsday-engine/3.x.nix b/pkgs/by-name/do/doomsday-engine/3.x.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +  symlinkJoin,
> +  fetchFromGitHub,
> +  glbinding,
> +  assimp,
> +  xorg,
> +}:
> +callPackage ./generic.nix {

```suggestion
callPackage (import ./generic.nix {
```
