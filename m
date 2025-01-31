From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeroad: 0.0.26 -> 0.27.0
Date: Fri, 31 Jan 2025 09:47:47 +0000
Message-ID: <378176.rc1936962390@nixpkgs.nixlore.dev>
In-Reply-To: <378176.patch.01f9ddad8e1a@nixpkgs.nixlore.dev>
References: <378176@nixpkgs.nixlore.dev> <378176.patch.01f9ddad8e1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378176#discussion_r1936962390
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/0ad/data.nix b/pkgs/games/0ad/data.nix
> @@ -10,8 +10,8 @@ stdenv.mkDerivation rec {
>    inherit (zeroad-unwrapped) version;
>  
>    src = fetchurl {
> -    url = "http://releases.wildfiregames.com/0ad-${version}-alpha-unix-data.tar.xz";
> -    sha256 = "sgDkhVj4goB5EOPGhlZ7ajliSNnUGAROz94JCwV3LX0=";
> +    url = "http://releases.wildfiregames.com/0ad-${version}-unix-data.tar.xz";
> +    sha256 = "PkiFWrjh74EnAzhGLIJwsBUhPxT14FSquSrXTV6lneo=";

While we're here, we should probably do some cleanup:
```suggestion
    hash = "sha256-PkiFWrjh74EnAzhGLIJwsBUhPxT14FSquSrXTV6lneo=";
```
