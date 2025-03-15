From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bolt-launcher: 0.9.0 -> 0.14.0, fix desktop item
Date: Sat, 15 Mar 2025 20:20:31 +0000
Message-ID: <389683.rc1997283353@nixpkgs.nixlore.dev>
In-Reply-To: <389683.patch.0eb226c50ea8@nixpkgs.nixlore.dev>
References: <389683@nixpkgs.nixlore.dev> <389683.patch.0eb226c50ea8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389683#discussion_r1997283353
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bolt-launcher/package.nix b/pkgs/by-name/bo/bolt-launcher/package.nix
> @@ -154,7 +154,7 @@ let
>          desktopName = "Bolt Launcher";
>          genericName = finalAttrs.pname;
>          comment = "An alternative launcher for RuneScape";
> -        exec = "${finalAttrs.pname}-${finalAttrs.version}";
> +        exec = "${finalAttrs.pname}";
>          icon = finalAttrs.pname;

```suggestion
        icon = "bolt-launcher";
```
