From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] owi: init at 0.2-unstable-2025-05-05
Date: Fri, 13 Jun 2025 04:50:52 +0000
Message-ID: <414133.rc2144198567@nixpkgs.nixlore.dev>
In-Reply-To: <414133@nixpkgs.nixlore.dev>
References: <414133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414133#discussion_r2144198567
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/smtml/default.nix b/pkgs/development/ocaml-modules/smtml/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +    hash = "sha256-QxVORnu28mcs54ZEPMxI5Bch/+/gkIfn0bTqrnSKUOw=";
> +  };
> +
> +  nativeBuildInputs = [
> +    menhir
> +  ];
> +
> +  buildInputs = [

This libraries must be “propagated”.
