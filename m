From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cppitertools: init at 2.1
Date: Mon, 22 Apr 2024 19:57:00 +0000
Message-ID: <306071.rc1575292621@nixpkgs.nixlore.dev>
In-Reply-To: <306071.patch.7117b64e4407@nixpkgs.nixlore.dev>
References: <306071@nixpkgs.nixlore.dev> <306071.patch.7117b64e4407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306071#discussion_r1575292621
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cp/cppitertools/package.nix b/pkgs/by-name/cp/cppitertools/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "cppitertools";
> +  version = "2.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "ryanhaining";
> +    repo = "cppitertools";
> +    rev = "v${finalAttrs.version}";

```suggestion
    rev = "refs/tags/v${finalAttrs.version}";
```

sometimes update bots get confused otherwise
