From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fstar: build with dune
Date: Tue, 26 Dec 2023 09:18:12 +0000
Message-ID: <275924.rc1436352819@nixpkgs.nixlore.dev>
In-Reply-To: <275924.patch.7653ecc0d59d@nixpkgs.nixlore.dev>
References: <275924@nixpkgs.nixlore.dev> <275924.patch.7653ecc0d59d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275924#discussion_r1436352819
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/fstar/dune.nix b/pkgs/development/compilers/fstar/dune.nix
> @@ -0,0 +1,53 @@
> [...]
> +}:
> +
> +buildDunePackage {
> +  pname = "fstar";
> +  inherit version src;
> +
> +  duneVersion = "3";
> +

```suggestion
```

This line is not needed.
