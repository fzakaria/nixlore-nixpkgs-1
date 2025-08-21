From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssl_quantum: init at 3.3.2
Date: Thu, 21 Aug 2025 00:56:39 +0000
Message-ID: <364167.rc2289612635@nixpkgs.nixlore.dev>
In-Reply-To: <364167.patch.cad7c1213ce1@nixpkgs.nixlore.dev>
References: <364167@nixpkgs.nixlore.dev> <364167.patch.cad7c1213ce1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364167#discussion_r2289612635
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8991,6 +8991,23 @@ with pkgs;
> [...]
> +    autoloadProviders = true;
> +
> +    extraINIConfig = {
> +      tls_system_default = {
> +        Groups = "X25519MLKEM768:X25519:P-256:X448:P-521:ffdhe2048:ffdhe3072";
> +      };
> +    };
> +    #    conf = ../development/libraries/openssl/quantum_safe.cnf;

What's this bit?
