From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] leancrypto: init at 1.9.1, gnutls: build with leancrypto for PQC
Date: Sat, 08 Mar 2025 12:50:31 +0000
Message-ID: <388091.rc1986071977@nixpkgs.nixlore.dev>
In-Reply-To: <388091.patch.6309837fd2c2@nixpkgs.nixlore.dev>
References: <388091@nixpkgs.nixlore.dev> <388091.patch.6309837fd2c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388091#discussion_r1986071977
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20250308125031.pRc2L2Kme6kKGAg3IVK3Qh2qmxTQl0Lh0bTXyQaivmg@z>

> diff --git a/pkgs/by-name/le/leancrypto/package.nix b/pkgs/by-name/le/leancrypto/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +stdenv.mkDerivation {
> +  name = "leancrypto";
> +  version = "1.2.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "smuellerDD";
> +    repo = "leancrypto";
> +    rev = "v1.2.0";

This should be reusing version
