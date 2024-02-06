From: "Sixstring982" <Sixstring982@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.capnp: init at 3.6.0
Date: Tue, 06 Feb 2024 15:52:57 +0000
Message-ID: <285652.rc1480075379@nixpkgs.nixlore.dev>
In-Reply-To: <285652.rc1479116795@nixpkgs.nixlore.dev>
References: <285652@nixpkgs.nixlore.dev> <285652.rc1479116795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285652#discussion_r1480075379
X-GitHub-Login: Sixstring982
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/capnp/default.nix b/pkgs/development/ocaml-modules/capnp/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    capnproto
> +  ];
> +
> +  buildInputs = [
> +    result

Sounds good -- fixed!

I have a hard time figuring out which build inputs need to be propagated.

How did you figure this out?
