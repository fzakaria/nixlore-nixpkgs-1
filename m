From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.gitlab: init at 0.1.8
Date: Fri, 05 Jul 2024 18:53:36 +0000
Message-ID: <324790.rc1667062236@nixpkgs.nixlore.dev>
In-Reply-To: <324790.patch.c1ee3e7ed5ea@nixpkgs.nixlore.dev>
References: <324790@nixpkgs.nixlore.dev> <324790.patch.c1ee3e7ed5ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324790#discussion_r1667062236
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/gitlab/default.nix b/pkgs/development/ocaml-modules/gitlab/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "tmcgilchrist";
> +    repo = "ocaml-gitlab";
> +    rev = "${version}";
> +    sha256 = "sha256-7pUpH1SoP4eW8ild5j+Tcy+aTXq0+eSkhKUOXJ6Z30k=";
> +  };
> +
> +  duneVersion = "3";

This is the default and is therefor not needed.
