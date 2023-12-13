From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.lancedb: init at 0.3.3
Date: Wed, 13 Dec 2023 23:35:52 +0000
Message-ID: <266845.rc1425993448@nixpkgs.nixlore.dev>
In-Reply-To: <266845.patch.6f4d6c12dae5@nixpkgs.nixlore.dev>
References: <266845@nixpkgs.nixlore.dev> <266845.patch.6f4d6c12dae5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266845#discussion_r1425993448
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pylance/default.nix b/pkgs/development/python-modules/pylance/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  '';
> +
> +  buildInputs = lib.optionals stdenv.isDarwin [
> +    Accelerate
> +    CoreFoundation
> +    Security
> +    libiconv
> +    protobuf

`protobuf` seems to be required also on non-Darwin systems.
