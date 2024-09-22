From: "patka-123" <patka-123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rainfrog: init at 0.2.4
Date: Sun, 22 Sep 2024 19:13:57 +0000
Message-ID: <342487.rc1770617012@nixpkgs.nixlore.dev>
In-Reply-To: <342487.rc1770585805@nixpkgs.nixlore.dev>
References: <342487@nixpkgs.nixlore.dev> <342487.rc1770585805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342487#discussion_r1770617012
X-GitHub-Login: patka-123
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

Oopsie. Thanks for noticing!
