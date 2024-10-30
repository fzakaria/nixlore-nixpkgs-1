From: "zi3m5f" <zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swaylock-plugin: init at unstable-2025-01-28
Date: Wed, 30 Oct 2024 13:38:13 +0000
Message-ID: <352330.rc1822659537@nixpkgs.nixlore.dev>
In-Reply-To: <352330.rc1822559330@nixpkgs.nixlore.dev>
References: <352330@nixpkgs.nixlore.dev> <352330.rc1822559330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352330#discussion_r1822659537
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swaylock-plugin/package.nix b/pkgs/by-name/sw/swaylock-plugin/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "mstoeckl";
> +    repo = "swaylock-plugin";
> +    rev = "v${version}";
> +    hash = "sha256-Kd6Gqs+YnQu3qKfEeqW5CG38bU2gH2hqjoFEojWa8a4=";
> +  };
> +in
> +stdenv.mkDerivation {

Documentation is always lacking but plenty of examples in the nixpkgs manual and new packages use it already, as you can easily see. In short it allows better overriding:
https://nixos.org/manual/nixpkgs/unstable/#mkderivation-recursive-attributes
https://nixos.org/manual/nixpkgs/unstable/#sec-pkg-overrideAttrs
