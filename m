From: "thenbe" <thenbe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rainfrog: init at 0.2.4
Date: Sun, 22 Sep 2024 16:06:58 +0000
Message-ID: <342487.rc1770585805@nixpkgs.nixlore.dev>
In-Reply-To: <342487.patch.9dedab31c0ea@nixpkgs.nixlore.dev>
References: <342487@nixpkgs.nixlore.dev> <342487.patch.9dedab31c0ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342487#discussion_r1770585805
X-GitHub-Login: thenbe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rainfrog/package.nix b/pkgs/by-name/ra/rainfrog/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  inherit version;
> +  pname = "rainfrog";
> +
> +  src = fetchFromGitHub {
> +    owner = "achristmascarl";
> +    repo = "rainfrog";
> +    rev = "v${version}";
> +    hash = "sha256-QeacInpGj2EO8jR1b+XqBr5qwAM1J5w01j54H6JSdUw=";

The hash should be updated for v0.2.3

```
specified: sha256-QeacInpGj2EO8jR1b+XqBr5qwAM1J5w01j54H6JSdUw=
   got:    sha256-2eadWYQbCRd9HkTvzwMo6qeCoFB6359TUpLFY5wkl7s
```
