From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opam: 2.1.5 -> 2.2.0
Date: Tue, 16 Jul 2024 09:09:13 +0000
Message-ID: <324381.rc1679037179@nixpkgs.nixlore.dev>
In-Reply-To: <324381.patch.3f6b0d69560a@nixpkgs.nixlore.dev>
References: <324381@nixpkgs.nixlore.dev> <324381.patch.3f6b0d69560a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324381#discussion_r1679037179
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ocaml/opam/default.nix b/pkgs/development/tools/ocaml/opam/default.nix
> @@ -88,33 +24,13 @@ in stdenv.mkDerivation {
>  
>    src = srcs.opam;

```suggestion
  src = fetchurl {
    url = "https://github.com/ocaml/opam/releases/download/2.2.0/opam-full-2.2.0-2.tar.gz";
    hash = "sha256-RZ7WTmZD8FxndWOgAOO6oFx2zlKAZOnLnObbSf/zfJc=";
  };
```
