From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] squashfsTools: 4.6.1 -> 4.7.2
Date: Sun, 14 Sep 2025 11:36:24 +0000
Message-ID: <415303.rc2347278516@nixpkgs.nixlore.dev>
In-Reply-To: <415303.patch.6f2d0ea94a8a@nixpkgs.nixlore.dev>
References: <415303@nixpkgs.nixlore.dev> <415303.patch.6f2d0ea94a8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415303#discussion_r2347278516
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sq/squashfsTools/package.nix b/pkgs/by-name/sq/squashfsTools/package.nix
> @@ -14,21 +14,15 @@
> [...]
>    pname = "squashfs";
> -  version = "4.6.1";
> +  version = "4.7.2";
>  
>    src = fetchFromGitHub {
>      owner = "plougher";
>      repo = "squashfs-tools";
>      rev = version;

```suggestion
    tag = version;
```
