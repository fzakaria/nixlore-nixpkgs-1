From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] errands: init at 45.1.9
Date: Fri, 26 Jan 2024 12:04:08 +0000
Message-ID: <278951.rc1467578409@nixpkgs.nixlore.dev>
In-Reply-To: <278951.r1845638041@nixpkgs.nixlore.dev>
References: <278951@nixpkgs.nixlore.dev> <278951.r1845638041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278951#discussion_r1467578409
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -673,6 +673,8 @@ with pkgs;
>  
>    enumer = callPackage ../tools/misc/enumer { };
>  
> +  errands = callPackage ../applications/misc/errands { };

Migrate to `pkgs/by-name` hierarchy.

Quick tuto: move `default.nix` to `pkgs/by-name/er/errands/package.nix` and remove this line:

```suggestion
```
