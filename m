From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.bigstringaf: 0.9.0 -> 0.10.0
Date: Tue, 18 Feb 2025 03:59:09 +0000
Message-ID: <373638.rc1959025640@nixpkgs.nixlore.dev>
In-Reply-To: <373638.patch.12732826b270@nixpkgs.nixlore.dev>
References: <373638@nixpkgs.nixlore.dev> <373638.patch.12732826b270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373638#discussion_r1959025640
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/bigstringaf/default.nix b/pkgs/development/ocaml-modules/bigstringaf/default.nix
> @@ -4,28 +4,44 @@
> [...]
> +    hash = "sha256-p1hdB3ArOd2UX7S6YvXCFbYjEiXdMDmBaC/lFQgua7Q=";
>    };
>  
>    nativeBuildInputs = [ pkg-config ];
> -  checkInputs = [ alcotest ];
> +  checkInputs = [
> +    alcotest
> +    dune-configurator

`dune-configurator` belongs to `buildInputs` rather than `checkInputs`.
