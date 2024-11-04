From: "iFreilicht" <iFreilicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinentry-kwallet: init at 3.03, kwalletcli: autoformat
Date: Mon, 04 Nov 2024 20:40:09 +0000
Message-ID: <344299.rc1828351597@nixpkgs.nixlore.dev>
In-Reply-To: <344299.rc1826564798@nixpkgs.nixlore.dev>
References: <344299@nixpkgs.nixlore.dev> <344299.rc1826564798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344299#discussion_r1828351597
X-GitHub-Login: iFreilicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pinentry-kwallet/package.nix b/pkgs/by-name/pi/pinentry-kwallet/package.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, kwalletcli }:
> +stdenv.mkDerivation {
> +  pname = "pinentry-kwallet";
> +  version = kwalletcli.version;
> +
> +  phases = [ "buildPhase" ];

Ah I didn't know about that, thanks! I now disabled all phases with `dont*`.
