From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.argon2: init at 1.0.2
Date: Mon, 30 Jun 2025 05:13:39 +0000
Message-ID: <418152.rc2174234933@nixpkgs.nixlore.dev>
In-Reply-To: <418152.patch.b2a585336d4e@nixpkgs.nixlore.dev>
References: <418152@nixpkgs.nixlore.dev> <418152.patch.b2a585336d4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418152#discussion_r2174234933
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/argon2/default.nix b/pkgs/development/ocaml-modules/argon2/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  minimalOCamlVersion = "4.02.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "Khady";
> +    repo = "ocaml-argon2";
> +    tag = version;
> +    hash = "sha256-m5yOMT33Z9LfjQg6QRBW6mjHNyIySq6somTFuGmL9xI=";
> +  };

It would be better to use the release artifact from <https://github.com/Khady/ocaml-argon2/releases/download/1.0.2/argon2-1.0.2.tbz>: it contains correct version information.
