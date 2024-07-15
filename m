From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arma3-unix-launcher: init at 413
Date: Mon, 15 Jul 2024 19:59:38 +0000
Message-ID: <324452.rc1678324795@nixpkgs.nixlore.dev>
In-Reply-To: <324452.patch.37671895b59d@nixpkgs.nixlore.dev>
References: <324452@nixpkgs.nixlore.dev> <324452.patch.37671895b59d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324452#discussion_r1678324795
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arma3-unix-launcher/package.nix b/pkgs/by-name/ar/arma3-unix-launcher/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +,
> +}:
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "arma3-unix-launcher";
> +  version = "383-unstable-2024-07-05";
> +  src = fetchFromGitHub {
> +    owner = "muttleyxd";
> +    repo = finalAttrs.pname;

```suggestion
    repo = "arma3-unix-launcher";
```

never use `finalAttrs.pname` in a url
