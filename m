From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arpa2-leaf: init at 0.2
Date: Sat, 31 May 2025 01:16:01 +0000
Message-ID: <412538.rc2116965398@nixpkgs.nixlore.dev>
In-Reply-To: <412538@nixpkgs.nixlore.dev>
References: <412538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412538#discussion_r2116965398
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/leaf-arpa2/package.nix b/pkgs/by-name/le/leaf-arpa2/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  quick-sasl,
> +  lillydap,
> +  nix-update-script,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  # leaf is already used
> +  pname = "leaf-arpa2";

Then how about we use the `arpa2-*` namespace for all `arpa2` derivations? So this would become `arpa2-leaf`.
