From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Initial RK3588 support in nixpkgs
Date: Sat, 02 Mar 2024 14:30:42 +0000
Message-ID: <292667.rc1509981980@nixpkgs.nixlore.dev>
In-Reply-To: <292667.patch.cf38d08863cf@nixpkgs.nixlore.dev>
References: <292667@nixpkgs.nixlore.dev> <292667.patch.cf38d08863cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292667#discussion_r1509981980
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rk/rkbin/package.nix b/pkgs/by-name/rk/rkbin/package.nix
> @@ -0,0 +1,32 @@
> +{ stdenv
> +, lib
> +, fetchFromGitHub
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "rkbin";
> +  version = "2023.07.26-${gitShort}";

@samueldr do you have any comments on this? There really isn't any version number in upstream other than just the commit history. I believe that this is the best approach from what I know but I'd love to hear your thoughts!
