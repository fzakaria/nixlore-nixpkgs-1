From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ocamlPackages.smtml: init at 0.7.0
Date: Tue, 10 Jun 2025 19:53:48 +0000
Message-ID: <414281.rc2138664503@nixpkgs.nixlore.dev>
In-Reply-To: <414281.patch.0c08c926fda5@nixpkgs.nixlore.dev>
References: <414281@nixpkgs.nixlore.dev> <414281.patch.0c08c926fda5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414281#discussion_r2138664503
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/prelude/default.nix b/pkgs/development/ocaml-modules/prelude/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  buildDunePackage,
> +  fetchzip,
> +}:
> +
> +buildDunePackage rec {
> +  pname = "prelude";
> +  version = "0.5";
> +

```suggestion

  minimalOCamlVersion = "4.13";

```
