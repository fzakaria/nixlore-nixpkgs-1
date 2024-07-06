From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-top: init 0.3.0
Date: Sat, 06 Jul 2024 20:58:28 +0000
Message-ID: <325117.rc1667440917@nixpkgs.nixlore.dev>
In-Reply-To: <325117@nixpkgs.nixlore.dev>
References: <325117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325117#discussion_r1667440917
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -39405,6 +39405,8 @@ with pkgs;
>  
>    nix-script = callPackage ../tools/nix/nix-script { };
>  
> +  nix-top = callPackage ../tools/package-management/nix-top { };

```suggestion
```
Move package to `pkgs/by-name/ni/nix-top/package.nix`.
Then, this entry at top-level is unnecessary.
