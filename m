From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_ocamlPackages.gluten:_0.3.0_=E2=86=92_0.5.0?=
Date: Tue, 05 Dec 2023 00:24:39 +0000
Message-ID: <271979.rc1414691957@nixpkgs.nixlore.dev>
In-Reply-To: <271979.rc1414683981@nixpkgs.nixlore.dev>
References: <271979@nixpkgs.nixlore.dev> <271979.rc1414683981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271979#discussion_r1414691957
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/gluten/eio.nix b/pkgs/development/ocaml-modules/gluten/eio.nix
> @@ -0,0 +1,12 @@
> [...]
> +  inherit (gluten) src version;
> +
> +  propagatedBuildInputs = [ gluten eio ];
> +
> +  meta = gluten.meta // {
> +    description = "EIO runtime for gluten";
> +  };
> +}

Oh, apologies misread the change a bit and thought it was only for the propagatedBuildInputs
