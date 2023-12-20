From: "Sixstring982" <Sixstring982@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.minttea: init at 0.0.1
Date: Wed, 20 Dec 2023 23:13:31 +0000
Message-ID: <275721.rc1433268704@nixpkgs.nixlore.dev>
In-Reply-To: <275721.rc1433207845@nixpkgs.nixlore.dev>
References: <275721@nixpkgs.nixlore.dev> <275721.rc1433207845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275721#discussion_r1433268704
X-GitHub-Login: Sixstring982
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/minttea/default.nix b/pkgs/development/ocaml-modules/minttea/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    url = "https://github.com/leostera/minttea/releases/download/${version}/minttea-${version}.tbz";
> +    hash = "sha256-Ca0wa6cYs+cuQr2igB7ZhtQ0Dtk=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    mdx
> +    riot
> +    tty

Perhaps -- let me figure out how to build locally, that will help me figure out what's going on here.
