From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunacy: init at 9.4.2.5022
Date: Mon, 01 Jan 2024 18:07:29 +0000
Message-ID: <278108.rc1439066764@nixpkgs.nixlore.dev>
In-Reply-To: <278108.patch.e63e189658a3@nixpkgs.nixlore.dev>
References: <278108@nixpkgs.nixlore.dev> <278108.patch.e63e189658a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278108#discussion_r1439066764
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lunacy/package.nix b/pkgs/by-name/lu/lunacy/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +, libXcursor
> +, openssl }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "lunacy";
> +  version = "9.3.3";
> +
> +  # see https://lunacy.docs.icons8.com/release-notes/

Move this comment to a changelog attribute. See https://nixos.org/manual/nixpkgs/stable/#var-meta-changelog
