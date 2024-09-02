From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yt-dlg: fix build
Date: Mon, 02 Sep 2024 19:14:41 +0000
Message-ID: <338987.rc1741209927@nixpkgs.nixlore.dev>
In-Reply-To: <338987.patch.6c7f4e924ee8@nixpkgs.nixlore.dev>
References: <338987@nixpkgs.nixlore.dev> <338987.patch.6c7f4e924ee8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338987#discussion_r1741209927
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yt/yt-dlg/package.nix b/pkgs/by-name/yt/yt-dlg/package.nix
> @@ -2,25 +2,10 @@
> [...]
> -          };
> -        };
> -      };
> -    });
> -
> -  python3Packages = python3'.pkgs;
> -
> +  python3Packages = python3.pkgs;

```suggestion
```
