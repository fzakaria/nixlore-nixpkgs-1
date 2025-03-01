From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssl: nixpkgs should unset NIX_SSL_FILE
Date: Sat, 01 Mar 2025 07:26:18 +0000
Message-ID: <385955.c2692035368@nixpkgs.nixlore.dev>
In-Reply-To: <385955@nixpkgs.nixlore.dev>
References: <385955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385955#issuecomment-2692035368
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(I commited the patch for openssl 3, but that only a port of the existing [patch on openssl 1.1](https://github.com/NixOS/nixpkgs/blob/7f25b31f07c3b4cbbefad89377318f014611a2e8/pkgs/development/libraries/openssl/1.1/nix-ssl-cert-file.patch). I have no clue if the behavior is correct)

This goes back to https://github.com/NixOS/nix/issues/921 and https://github.com/NixOS/nixpkgs/commit/942dbf89c6120cb5b52fb2ab456855d1fbf2994e
