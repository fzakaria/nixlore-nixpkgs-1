From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] revolver: init at 0.2.4-unstable-2020-09-30
Date: Sun, 21 Jul 2024 19:26:59 +0000
Message-ID: <327424.rc1685798967@nixpkgs.nixlore.dev>
In-Reply-To: <327424.patch.51b146b238ac@nixpkgs.nixlore.dev>
References: <327424@nixpkgs.nixlore.dev> <327424.patch.51b146b238ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327424#discussion_r1685798967
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/revolver/package.nix b/pkgs/by-name/re/revolver/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +    repo = "revolver";
> +    rev = "6424e6cb14da38dc5d7760573eb6ecb2438e9661";
> +    hash = "sha256-2onqjtPIsgiEJj00oP5xXGkPZGQpGPVwcBOhmicqKcs=";
> +  };
> +
> +  strictDeps = true;
> +  dontConfigure = true;
> +  dontBuild = true;

```suggestion
```
If they source tarball does not contain the necessary files, this is just a noop and can be left untouched.
