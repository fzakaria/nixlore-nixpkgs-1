From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssl_quantum: init at 3.3.2
Date: Sat, 11 Jan 2025 10:01:26 +0000
Message-ID: <364167.rc1911957679@nixpkgs.nixlore.dev>
In-Reply-To: <364167.patch.cad7c1213ce1@nixpkgs.nixlore.dev>
References: <364167@nixpkgs.nixlore.dev> <364167.patch.cad7c1213ce1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364167#discussion_r1911957679
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
> @@ -264,7 +268,6 @@ let
>                  --add-flags "rehash"
>              ''
>          + ''
> -

If you revert this deletion, it should not rebuild the original openssl.
