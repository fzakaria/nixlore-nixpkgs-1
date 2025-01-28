From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.mustache:_3.1.0_->_3.3.0,_ocamlPa?= =?utf-8?q?ckages.mustache-cli:_i=E2=80=A6?=
Date: Tue, 28 Jan 2025 20:35:54 +0000
Message-ID: <377574.rc1932825551@nixpkgs.nixlore.dev>
In-Reply-To: <377574.patch.9d88c200bb53@nixpkgs.nixlore.dev>
References: <377574@nixpkgs.nixlore.dev> <377574.patch.9d88c200bb53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377574#discussion_r1932825551
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/mustache/base.nix b/pkgs/development/ocaml-modules/mustache/base.nix
> @@ -0,0 +1,27 @@
> [...]
> +  ounit,
> +  doCheck ? true,
> +  nativeBuildInputs ? [ ],
> +}:
> +buildDunePackage rec {
> +  pname = "mustache";
> +  version = "3.3.0";
> +  duneVersion = "3";

Not needed, this is the default
