From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] textidote: init at 0.8.3
Date: Sat, 10 Aug 2024 14:33:27 +0000
Message-ID: <321054.rc1712656350@nixpkgs.nixlore.dev>
In-Reply-To: <321054.patch.c358956633a3@nixpkgs.nixlore.dev>
References: <321054@nixpkgs.nixlore.dev> <321054.patch.c358956633a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321054#discussion_r1712656350
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/textidote/package.nix b/pkgs/by-name/te/textidote/package.nix
> @@ -0,0 +1,124 @@
> [...]
> +
> +    dontFixup = true;
> +    outputHashMode = "recursive";
> +    outputHashAlgo = "sha256";
> +    outputHash = "sha256-LrFClt8zN/ma42+Yoqwoy03TCuC3JfAeb02vehkljBo=";
> +  };
> +in
> +stdenv.mkDerivation {

```suggestion
stdenv.mkDerivation (finalAttrs: {
```
