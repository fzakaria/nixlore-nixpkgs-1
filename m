From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Pacakges.fenics-dolfinx: init at 0.9.0.post1
Date: Thu, 08 May 2025 23:35:30 +0000
Message-ID: <404613.rc2080634218@nixpkgs.nixlore.dev>
In-Reply-To: <404613.patch.f76bdc0af6d5@nixpkgs.nixlore.dev>
References: <404613@nixpkgs.nixlore.dev> <404613.patch.f76bdc0af6d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404613#discussion_r2080634218
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dolfinx/package.nix b/pkgs/by-name/do/dolfinx/package.nix
> @@ -0,0 +1,114 @@
> [...]
> +
> +      nativeCheckInputs = [ catch2_3 ];
> +
> +      doCheck = true;
> +
> +      installPhase = ''
> +        install -D unittests $out/bin/unittests
> +      '';

Why do we need to install the unittest binary?
