From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libiff,libilbm: init at 0-unstable-2024-03-02
Date: Wed, 01 May 2024 14:52:57 +0000
Message-ID: <308273.rc1586383543@nixpkgs.nixlore.dev>
In-Reply-To: <308273.patch.71d8b8957344@nixpkgs.nixlore.dev>
References: <308273@nixpkgs.nixlore.dev> <308273.patch.71d8b8957344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308273#discussion_r1586383543
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libiff/package.nix b/pkgs/by-name/li/libiff/package.nix
> @@ -0,0 +1,34 @@
> +{ stdenv
> +, fetchFromGitHub
> +, lib
> +, autoreconfHook
> +}:
> +
> +stdenv.mkDerivation rec {
> +  name = "libiff";

This should be pname.
