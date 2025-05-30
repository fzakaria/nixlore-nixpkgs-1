From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pokemon-colorscripts: init at 2024-10-19-8fab453
Date: Fri, 30 May 2025 21:08:38 +0000
Message-ID: <412473.rc2116655346@nixpkgs.nixlore.dev>
In-Reply-To: <412473.patch.987d604b8716@nixpkgs.nixlore.dev>
References: <412473@nixpkgs.nixlore.dev> <412473.patch.987d604b8716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412473#discussion_r2116655346
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2367,6 +2367,8 @@ with pkgs;
>      electron = electron_35;
>    };
>  
> +  pokemon-colorscripts = callPackage ../by-name/po/pokemon-colorscripts/package.nix { };
> +

There is no need to declare the package within `pkgs/top-level/all-packages.nix` when declaring them within `pkgs/by-name`!
```suggestion
```
