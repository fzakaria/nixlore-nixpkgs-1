From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] caqti: 2.1.1 -> 2.2.4 and init caqti-eio at 2.2.4
Date: Tue, 17 Jun 2025 03:04:38 +0000
Message-ID: <417289.rc2151230130@nixpkgs.nixlore.dev>
In-Reply-To: <417289.patch.177303c75def@nixpkgs.nixlore.dev>
References: <417289@nixpkgs.nixlore.dev> <417289.patch.177303c75def@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417289#discussion_r2151230130
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/caqti/driver-sqlite3.nix b/pkgs/development/ocaml-modules/caqti/driver-sqlite3.nix
> @@ -14,7 +15,7 @@ buildDunePackage {
>      ocaml_sqlite3
>    ];
>  
> -  checkInputs = [ alcotest ];
> +  checkInputs = [ alcotest dune-site ];

`nixfmt` is a butthead… this needs to be 2 lines
