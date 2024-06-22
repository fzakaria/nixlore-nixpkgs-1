From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] abcl: fix visibility of CLASSPATH
Date: Sat, 22 Jun 2024 02:47:37 +0000
Message-ID: <321645.rc1649537252@nixpkgs.nixlore.dev>
In-Reply-To: <321645.patch.993ce594b52b@nixpkgs.nixlore.dev>
References: <321645@nixpkgs.nixlore.dev> <321645.patch.993ce594b52b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321645#discussion_r1649537252
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/abcl/default.nix b/pkgs/development/compilers/abcl/default.nix
> @@ -1,5 +1,6 @@
>  { lib
>  , stdenv
> +, pkgs

```suggestion
```

there's nearly never a good reason to pass in `pkgs`
