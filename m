From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] i2pd-tools: init at 2.56.0
Date: Sat, 08 Mar 2025 20:54:21 +0000
Message-ID: <387286.rc1986153209@nixpkgs.nixlore.dev>
In-Reply-To: <387286.patch.86ced763827c@nixpkgs.nixlore.dev>
References: <387286@nixpkgs.nixlore.dev> <387286.patch.86ced763827c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387286#discussion_r1986153209
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/i2/i2pd-tools/package.nix b/pkgs/by-name/i2/i2pd-tools/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  stdenv,
> +  fetchgit,
> +  boost,
> +  zlib,
> +  openssl,
> +}:
> +
> +stdenv.mkDerivation rec {

Do not use `rec` here, prefer `(finalAttrs:`
