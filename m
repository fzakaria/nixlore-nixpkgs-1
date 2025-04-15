From: "mjoerg" <mjoerg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: 8.1.1 -> 8.2.100
Date: Tue, 15 Apr 2025 13:46:33 +0000
Message-ID: <397870.rc2044585890@nixpkgs.nixlore.dev>
In-Reply-To: <397870.patch.c966c23abdc4@nixpkgs.nixlore.dev>
References: <397870@nixpkgs.nixlore.dev> <397870.patch.c966c23abdc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397870#discussion_r2044585890
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/calibre/package.nix b/pkgs/by-name/ca/calibre/package.nix
> @@ -35,11 +35,11 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "calibre";
> -  version = "8.1.1";
> +  version = "8.2.1";

```suggestion
  version = "8.2.100";
```
