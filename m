From: "Sixstring982" <Sixstring982@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.type_id: Init at 0.0.1
Date: Thu, 22 Feb 2024 15:28:48 +0000
Message-ID: <289089.rc1499431396@nixpkgs.nixlore.dev>
In-Reply-To: <289089.rc1491982474@nixpkgs.nixlore.dev>
References: <289089@nixpkgs.nixlore.dev> <289089.rc1491982474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289089#discussion_r1499431396
X-GitHub-Login: Sixstring982
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/type_id/default.nix b/pkgs/development/ocaml-modules/type_id/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  ];
> +
> +  doCheck = true;
> +
> +  meta = {
> +    description = "Type identifiers, useful for runtime type-safe casting/coersions";
> +    homepage = "https://github.com/skolemlabs/type_eq";
> +    changelog = "https://github.com/skolemlabs/type_eq/blob/${version}/CHANGES.md";

Whoops! I've done that a lot with this project :sigh:

Fixed!
