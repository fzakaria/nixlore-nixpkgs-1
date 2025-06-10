From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ocamlPackages.smtml: init at 0.7.0
Date: Tue, 10 Jun 2025 20:03:38 +0000
Message-ID: <414281.rc2138678817@nixpkgs.nixlore.dev>
In-Reply-To: <414281.patch.14529c28c637@nixpkgs.nixlore.dev>
References: <414281@nixpkgs.nixlore.dev> <414281.patch.14529c28c637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414281#discussion_r2138678817
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/scfg/default.nix b/pkgs/development/ocaml-modules/scfg/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    menhir
> +    menhirLib
> +    prelude
> +    sedlex
> +  ];
> +
> +  checkInputs = [
> +    writableTmpDirAsHomeHook

This is a cool workaround, but really there is an upstream bug (they are not testing what they intend to test) that you may want to report.
