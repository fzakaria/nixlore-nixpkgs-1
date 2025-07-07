From: "sielicki" <sielicki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lswmi: init at v1.2.0
Date: Mon, 07 Jul 2025 03:59:14 +0000
Message-ID: <423087.rc2188916390@nixpkgs.nixlore.dev>
In-Reply-To: <423087.rc2188911519@nixpkgs.nixlore.dev>
References: <423087@nixpkgs.nixlore.dev> <423087.rc2188911519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423087#discussion_r2188916390
X-GitHub-Login: sielicki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ls/lswmi/package.nix b/pkgs/by-name/ls/lswmi/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  pname = "lswmi";
> +  version = "1.2.0";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "Wer-Wolf";
> +    repo = "lswmi";
> +    rev = "v${version}";

Took this suggestion in 30ec49c93f65a28746f2dcba20ee6e9f96bc39b0

fwiw, the previous version is what is output from https://github.com/nix-community/nix-init, please consider opening an issue over there if there's a strong reason to prefer the tag attr over the rev attr.
