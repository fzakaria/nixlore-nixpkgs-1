From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.niquests: init at 3.14.1
Date: Thu, 26 Jun 2025 05:56:40 +0000
Message-ID: <419602.rc2168188211@nixpkgs.nixlore.dev>
In-Reply-To: <419602.rc2166818097@nixpkgs.nixlore.dev>
References: <419602@nixpkgs.nixlore.dev> <419602.rc2166818097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419602#discussion_r2168188211
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qh3/default.nix b/pkgs/development/python-modules/qh3/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +  cargoDeps = rustPlatform.fetchCargoVendor {
> +    inherit pname version src;
> +    hash = "sha256-60CNjI3d0pCk6L0nzM+Dbtg8CTppudZPudvY0MFFHvI=";
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +    rustfmt

did you build it in a devshell and then with Nix or immediately with Nix? i wonder which of the environments might've called rustfmt

(who the hell checks the formatting during build?)
