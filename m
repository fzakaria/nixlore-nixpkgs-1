From: "Sixstring982" <Sixstring982@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.capnp: init at 3.6.0
Date: Tue, 06 Feb 2024 15:59:36 +0000
Message-ID: <285652.rc1480085796@nixpkgs.nixlore.dev>
In-Reply-To: <285652.rc1479117634@nixpkgs.nixlore.dev>
References: <285652@nixpkgs.nixlore.dev> <285652.rc1479117634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285652#discussion_r1480085796
X-GitHub-Login: Sixstring982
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

Hmm I'm not sure why. I think these tests seemed a little difficult to get working.

But they weren't -- looks like enabling them wasn't so bad!
They seem like they're pretty fast, too.
