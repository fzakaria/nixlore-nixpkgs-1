From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mkdocs-material-insiders: init at 9.5.40-insiders-4.53.14
Date: Sat, 11 Jan 2025 11:06:40 +0000
Message-ID: <344616.rc1911965436@nixpkgs.nixlore.dev>
In-Reply-To: <344616.patch.daf2506c851e@nixpkgs.nixlore.dev>
References: <344616@nixpkgs.nixlore.dev> <344616.patch.daf2506c851e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344616#discussion_r1911965436
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mkdocs-material-insiders/default.nix b/pkgs/development/python-modules/mkdocs-material-insiders/default.nix
> @@ -0,0 +1,103 @@
> [...]
> +  pname = "mkdocs-material";
> +  version = "9.5.49-insiders-4.53.14";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "squidfunk";
> +    repo = "mkdocs-material-insiders";
> +    private = true;

imo this package should be in your own repo, we already have [mkdocs-material](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/python-modules/mkdocs-material/default.nix) in nixpkgs which can be built by hydra without impure tricks
