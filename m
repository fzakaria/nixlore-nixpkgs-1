From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lessc: repackage with buildNpmPackage
Date: Thu, 01 Aug 2024 20:05:00 +0000
Message-ID: <323705.rc1700779236@nixpkgs.nixlore.dev>
In-Reply-To: <323705.patch.ffb0c35cb985@nixpkgs.nixlore.dev>
References: <323705@nixpkgs.nixlore.dev> <323705.patch.ffb0c35cb985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323705#discussion_r1700779236
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/lessc/wrapper/default.nix b/pkgs/by-name/le/lessc/wrapper/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  makeWrapper,
> +  lessc,
> +  plugins ? [ ],
> +}:
> +
> +let
> +  makeNodePath = paths: lib.makeSearchPath "/lib/node_modules" paths;
> +in

```suggestion
```
