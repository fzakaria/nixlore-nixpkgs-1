From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ouroboros: init at 0.20.1
Date: Sun, 12 Nov 2023 21:29:52 +0000
Message-ID: <267080.rc1390486088@nixpkgs.nixlore.dev>
In-Reply-To: <267080.patch.76652adb6d52@nixpkgs.nixlore.dev>
References: <267080@nixpkgs.nixlore.dev> <267080.patch.76652adb6d52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267080#discussion_r1390486088
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/ouroboros/default.nix b/pkgs/applications/networking/ouroboros/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +, libgcrypt
> +, openssl
> +, pkg-config
> +, protobuf
> +, protobufc
> +, systemd
> +}:
> +stdenv.mkDerivation rec {

suggestion: Use [`finalAttrs`](https://nixos.org/manual/nixpkgs/stable/#mkderivation-recursive-attributes) to avoid `rec`
