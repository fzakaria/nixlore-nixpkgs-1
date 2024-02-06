From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.capnp: init at 3.6.0
Date: Tue, 06 Feb 2024 01:26:15 +0000
Message-ID: <285652.rc1479117634@nixpkgs.nixlore.dev>
In-Reply-To: <285652.patch.16d31d346c8d@nixpkgs.nixlore.dev>
References: <285652@nixpkgs.nixlore.dev> <285652.patch.16d31d346c8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285652#discussion_r1479117634
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/capnp/default.nix b/pkgs/development/ocaml-modules/capnp/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    ocplib-endian
> +    res
> +    stdint
> +  ];
> +
> +  doCheck = false;

This line without a comment is surprising. Are tests costly, broken, irrelevant?
