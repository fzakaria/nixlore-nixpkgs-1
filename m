From: "Sixstring982" <Sixstring982@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.capnp: init at 3.6.0
Date: Tue, 06 Feb 2024 15:59:50 +0000
Message-ID: <285652.rc1480086209@nixpkgs.nixlore.dev>
In-Reply-To: <285652.rc1479118157@nixpkgs.nixlore.dev>
References: <285652@nixpkgs.nixlore.dev> <285652.rc1479118157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285652#discussion_r1480086209
X-GitHub-Login: Sixstring982
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/capnp/default.nix b/pkgs/development/ocaml-modules/capnp/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  doCheck = false;
> +
> +  meta = {
> +    description = "OCaml code generation plugin for the Cap'n Proto serialization framework";
> +    homepage = "https://github.com/capnproto/capnp-ocaml";
> +    changelog = "https://github.com/capnproto/capnp-ocaml/blob/${version}/CHANGES.md";
> +    license = lib.licenses.bsd3;

Oops, you're right! Fixed.
