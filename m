From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dendropy: 4.5.1 -> 5.0.2
Date: Mon, 15 Jul 2024 02:31:10 +0000
Message-ID: <326199.rc1677267059@nixpkgs.nixlore.dev>
In-Reply-To: <326199.rc1677252192@nixpkgs.nixlore.dev>
References: <326199@nixpkgs.nixlore.dev> <326199.rc1677252192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326199#discussion_r1677267059
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/paup/package.nix b/pkgs/by-name/pa/paup/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  nativeBuildInputs = [ autoPatchelfHook ];
> +  buildInputs = [ curl gfortran zlib ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin
> +    mv paup $out/bin

Done.
