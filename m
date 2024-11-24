From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qbittorrent-enhanced: 4.6.7.10 -> 5.0.2.10; add nox variant
Date: Sun, 24 Nov 2024 13:32:47 +0000
Message-ID: <358112.rc1855451701@nixpkgs.nixlore.dev>
In-Reply-To: <358112.patch.612f8258d728@nixpkgs.nixlore.dev>
References: <358112@nixpkgs.nixlore.dev> <358112.patch.612f8258d728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358112#discussion_r1855451701
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15462,6 +15462,8 @@ with pkgs;
>    };
>    qbittorrent-nox = qbittorrent.override { guiSupport = false; };
>  
> +  qbittorrent-enhanced-nox = callPackage ../by-name/qb/qbittorrent-enhanced/package.nix { guiSupport = false; };

```suggestion
  qbittorrent-enhanced-nox = qbittorrent-enhanced.override { guiSupport = false; };
```
