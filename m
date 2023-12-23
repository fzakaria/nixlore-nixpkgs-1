From: "Sixstring982" <Sixstring982@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.kqueue: init at 0.3.0
Date: Sat, 23 Dec 2023 19:32:46 +0000
Message-ID: <276109.rc1435686751@nixpkgs.nixlore.dev>
In-Reply-To: <276109.rc1435613021@nixpkgs.nixlore.dev>
References: <276109@nixpkgs.nixlore.dev> <276109.rc1435613021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276109#discussion_r1435686751
X-GitHub-Login: Sixstring982
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/kqueue/default.nix b/pkgs/development/ocaml-modules/kqueue/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    hash = "sha256-MKRCyN6q9euTEgHIhldGGH8FwuLblWYNG+SiCMWBP6Y=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    dune-configurator
> +    ppx_expect
> +    ppx_optcomp
> +  ];

Sure, makes sense to me! Done.
