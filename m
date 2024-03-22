From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tenv: init 1.2.0
Date: Fri, 22 Mar 2024 09:57:28 +0000
Message-ID: <297642.rc1535330141@nixpkgs.nixlore.dev>
In-Reply-To: <297642.patch.0bbf8e0e9af7@nixpkgs.nixlore.dev>
References: <297642@nixpkgs.nixlore.dev> <297642.patch.0bbf8e0e9af7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297642#discussion_r1535330141
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tenv/package.nix b/pkgs/by-name/te/tenv/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  pname = "tenv";
> +  version = "v1.2.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "tofuutils";
> +    repo = "tenv";
> +    rev = version;
> +    sha256 = "sha256-yLNdBwKF6Jts661P+YZhFGNr71TG7Scb6RGvFxTLqYQ=";

```suggestion
    hash = "sha256-yLNdBwKF6Jts661P+YZhFGNr71TG7Scb6RGvFxTLqYQ=";
```
Current consensus is to use `hash` instead of `sha256`.
