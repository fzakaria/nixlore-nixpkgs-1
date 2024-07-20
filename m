From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haylxon: init at 1.0.0
Date: Sat, 20 Jul 2024 13:16:47 +0000
Message-ID: <328651.rc1685432629@nixpkgs.nixlore.dev>
In-Reply-To: <328651.r2189981480@nixpkgs.nixlore.dev>
References: <328651@nixpkgs.nixlore.dev> <328651.r2189981480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328651#discussion_r1685432629
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hx/hxn/package.nix b/pkgs/by-name/hx/hxn/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  rustPlatform,
> +  fetchCrate,
> +  stdenv,
> +  darwin,
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "hxn";

If the package directory is changed I suggest changing the package name too:
```suggestion
  pname = "haylxon";
```
