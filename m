From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.gitlab: init at 0.1.8
Date: Fri, 05 Jul 2024 22:02:02 +0000
Message-ID: <324790.rc1667182343@nixpkgs.nixlore.dev>
In-Reply-To: <324790.patch.c1ee3e7ed5ea@nixpkgs.nixlore.dev>
References: <324790@nixpkgs.nixlore.dev> <324790.patch.c1ee3e7ed5ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324790#discussion_r1667182343
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/gitlab/default.nix b/pkgs/development/ocaml-modules/gitlab/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    atdgen
> +    yojson
> +    iso8601
> +  ];
> +
> +  doCheck = true;
> +
> +  meta = with lib; {

1. Changelog is missing:

> changelog = "https://github.com/tmcgilchrist/ocaml-gitlab/releases/tag/${version}";

---

2. Nested `with` is discouraged. (Nested means more than one.)

![image](https://github.com/NixOS/nixpkgs/assets/5861043/e27fc795-2810-447e-9ee9-768f0621b5e4)
