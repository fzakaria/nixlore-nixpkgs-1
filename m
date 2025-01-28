From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.mustache:_3.1.0_->_3.3.0,_ocamlPa?= =?utf-8?q?ckages.mustache-cli:_i=E2=80=A6?=
Date: Tue, 28 Jan 2025 20:36:07 +0000
Message-ID: <377574.rc1932825783@nixpkgs.nixlore.dev>
In-Reply-To: <377574@nixpkgs.nixlore.dev>
References: <377574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377574#discussion_r1932825783
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/mustache/cli.nix b/pkgs/development/ocaml-modules/mustache/cli.nix
> @@ -0,0 +1,53 @@
> [...]
> +      menhir
> +    ];
> +  };
> +in
> +buildDunePackage rec {
> +  pname = "mustache-cli";
> +  inherit (mustache) version src;
> +  duneVersion = "3";

Not needed
