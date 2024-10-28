From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] q2pro: init at r3510
Date: Mon, 28 Oct 2024 12:22:17 +0000
Message-ID: <286460.rc1818965880@nixpkgs.nixlore.dev>
In-Reply-To: <286460.patch.2ff03b2eb206@nixpkgs.nixlore.dev>
References: <286460@nixpkgs.nixlore.dev> <286460.patch.2ff03b2eb206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286460#discussion_r1818965880
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/q2/q2pro/package.nix b/pkgs/by-name/q2/q2pro/package.nix
> @@ -0,0 +1,108 @@
> [...]
> +  versionCheckHook,
> +  x11Support ? stdenv.isLinux,
> +  waylandSupport ? stdenv.isLinux,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: rec {
> +  pname = "q2pro";
> +  version = "r3510";

version should not prefix with a letter, see https://github.com/NixOS/nixpkgs/tree/master/pkgs#versioning
