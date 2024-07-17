From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] any-nix-shell: 1.2.1 -> 2.0.0
Date: Wed, 17 Jul 2024 10:07:10 +0000
Message-ID: <327866.rc1680790457@nixpkgs.nixlore.dev>
In-Reply-To: <327866.patch.54ca7f915496@nixpkgs.nixlore.dev>
References: <327866@nixpkgs.nixlore.dev> <327866.patch.54ca7f915496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327866#discussion_r1680790457
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/any-nix-shell/package.nix b/pkgs/by-name/an/any-nix-shell/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +      hash = "sha256-Bl4akNy3Aj7LkHTnKOsIdYbIc8LvFH7rjg89QPoLaYk=";
> +    })
> +  ];
> +
> +  strictDeps = true;
> +  nativeBuildInputs = [ makeWrapper ];
> +  buildInputs = [ bash ];
> +  installPhase = ''

runHooks
