From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mirage-crypto-rng: remove spurious mtime dependency
Date: Wed, 10 Jan 2024 20:30:20 +0000
Message-ID: <280077.rc1447934608@nixpkgs.nixlore.dev>
In-Reply-To: <280077.patch.87bd3dd06588@nixpkgs.nixlore.dev>
References: <280077@nixpkgs.nixlore.dev> <280077.patch.87bd3dd06588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280077#discussion_r1447934608
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/mirage-crypto/rng.nix b/pkgs/development/ocaml-modules/mirage-crypto/rng.nix
> @@ -1,5 +1,5 @@
>  { buildDunePackage, mirage-crypto, ounit2, randomconv, dune-configurator
> -, cstruct, duration, logs, mtime, ocaml_lwt }:
> +, cstruct, duration, logs, ocaml_lwt }:

```suggestion
, cstruct, duration, logs }:
```
