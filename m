From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.apron:_0.9.14_=E2=86=92_0.9.15?=
Date: Mon, 17 Jun 2024 11:26:37 +0000
Message-ID: <318075.rc1642658529@nixpkgs.nixlore.dev>
In-Reply-To: <318075.rc1641577608@nixpkgs.nixlore.dev>
References: <318075@nixpkgs.nixlore.dev> <318075.rc1641577608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318075#discussion_r1642658529
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/apron/default.nix b/pkgs/development/ocaml-modules/apron/default.nix
> @@ -4,26 +4,23 @@
> [...]
> -  # TODO: Doesn't produce the library correctly if true
> -  strictDeps = false;
> -
>    outputs = [ "out" "dev" ];
>  
>    configurePhase = ''
>      runHook preConfigure
> -    ./configure -prefix $out ${lib.optionalString stdenv.isDarwin "-no-strip"}

Thanks. I hope this is addressed by that PR:  #320517
