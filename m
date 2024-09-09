From: "PhilVoel" <PhilVoel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.terml: init at 0.0.1
Date: Mon, 09 Sep 2024 15:26:19 +0000
Message-ID: <340680.rc1750473899@nixpkgs.nixlore.dev>
In-Reply-To: <340680.rc1749722510@nixpkgs.nixlore.dev>
References: <340680@nixpkgs.nixlore.dev> <340680.rc1749722510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340680#discussion_r1750473899
X-GitHub-Login: PhilVoel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/terml/default.nix b/pkgs/development/ocaml-modules/terml/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    rev = "${version}";
> +    hash = "sha256-2ifMfUaYYsCFOACgXgJ5IuoSEicHyIqumLpun2ZqcDc=";
> +  };
> +
> +  propagatedBuildInputs = [ uutf ];
> +
> +  duneVersion = "3";
> +

Fine by me. I force-pushed the change to my fork.
