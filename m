From: "marzipankaiser" <marzipankaiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python311Packages.spsdk: 2.0.1 -> 2.1.0
Date: Tue, 20 Feb 2024 20:03:55 +0000
Message-ID: <289865.rc1496419583@nixpkgs.nixlore.dev>
In-Reply-To: <289865.rc1496333465@nixpkgs.nixlore.dev>
References: <289865@nixpkgs.nixlore.dev> <289865.rc1496333465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289865#discussion_r1496419583
X-GitHub-Login: marzipankaiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pynitrokey/package.nix b/pkgs/by-name/py/pynitrokey/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +, fetchPypi
> +, rustPlatform
> +}:
> +
> +let
> +  python = python3.override {
> +    packageOverrides = self: super: {
> +      cryptography = super.cryptography.overridePythonAttrs (old: rec {

Ah, too bad. (I feared/suspected that this would be the case.)
Thanks for explaining.
