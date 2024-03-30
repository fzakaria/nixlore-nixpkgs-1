From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Added details and warnings to nukeReferences
Date: Sat, 30 Mar 2024 00:38:16 +0000
Message-ID: <298559.rc1544979404@nixpkgs.nixlore.dev>
In-Reply-To: <298559.patch.e46140515d5d@nixpkgs.nixlore.dev>
References: <298559@nixpkgs.nixlore.dev> <298559.patch.e46140515d5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298559#discussion_r1544979404
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/nuke-references/default.nix b/pkgs/build-support/nuke-references/default.nix
> @@ -40,4 +40,17 @@ stdenvNoCC.mkDerivation {
>    };
>  
>    meta.mainProgram = "nuke-refs";
> +  meta.description = lib.mdDoc ''

```suggestion
  meta.description = "Replaces all references to the Nix store in the specified files with a non-existent path";
  meta.longDescription = ''
```
