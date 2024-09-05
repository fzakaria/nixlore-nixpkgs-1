From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alioth: init at 0.5.0
Date: Thu, 05 Sep 2024 12:44:03 +0000
Message-ID: <339782.rc1745444016@nixpkgs.nixlore.dev>
In-Reply-To: <339782.patch.9a37f1e2a327@nixpkgs.nixlore.dev>
References: <339782@nixpkgs.nixlore.dev> <339782.patch.9a37f1e2a327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339782#discussion_r1745444016
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alioth/package.nix b/pkgs/by-name/al/alioth/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +    hash = "sha256-K0Hx6EJYyPJZA+FLIj44BtUuZZOqWW2DUJt1QbeZyu0=";
> +  };
> +
> +  cargoHash = "sha256-J+1SXHQJJxT0qN/ELAvwQFnKCo13ZrQClpbfleM4PkA=";
> +
> +  separateDebugInfo = true;
> +
> +  cargoTestFlags = [

Is it possible to use `checkFlags`? https://nixos.org/manual/nixpkgs/unstable/#running-package-tests
