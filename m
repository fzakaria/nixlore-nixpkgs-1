From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.dream-html: init at 3.10.1
Date: Wed, 11 Jun 2025 06:07:34 +0000
Message-ID: <415700.rc2139283419@nixpkgs.nixlore.dev>
In-Reply-To: <415700.patch.2ced86ef529c@nixpkgs.nixlore.dev>
References: <415700@nixpkgs.nixlore.dev> <415700.patch.2ced86ef529c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415700#discussion_r2139283419
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/dream-html/pure.nix b/pkgs/development/ocaml-modules/dream-html/pure.nix
> @@ -0,0 +1,25 @@
> [...]
> +    repo = "dream-html";
> +    tag = "v${version}";
> +    hash = "sha256-LywQG5AaQrrq8lW+aN1doB1MKPSMciZISOeo583Kr9k=";
> +  };
> +
> +  propagatedBuildInputs = [ uri ];
> +
> +  meta = {

Add yourself as maintainer here as well please
