From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] mmdebstrap: init at 1.4.0
Date: Sun, 26 Nov 2023 13:44:43 +0000
Message-ID: <270095.rc1405402857@nixpkgs.nixlore.dev>
In-Reply-To: <270095.patch.0b470ec47833@nixpkgs.nixlore.dev>
References: <270095@nixpkgs.nixlore.dev> <270095.patch.0b470ec47833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270095#discussion_r1405402857
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/je/jetring/package.nix b/pkgs/by-name/je/jetring/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +, stdenv
> +, fetchFromGitLab
> +, gnupg
> +, perl
> +, jetring
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {

If gcc is not needed, use `stdenvNoCC`
