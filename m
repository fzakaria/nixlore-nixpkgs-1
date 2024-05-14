From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eyewitness: init at 20230525.1
Date: Tue, 14 May 2024 00:44:44 +0000
Message-ID: <308431.rc1599246260@nixpkgs.nixlore.dev>
In-Reply-To: <308431.patch.9b34b3f7379f@nixpkgs.nixlore.dev>
References: <308431@nixpkgs.nixlore.dev> <308431.patch.9b34b3f7379f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308431#discussion_r1599246260
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ey/eyewitness/package.nix b/pkgs/by-name/ey/eyewitness/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +, cmake
> +, xvfb-run
> +, firefox-esr
> +, geckodriver
> +, makeWrapper
> +}:
> +
> +stdenv.mkDerivation rec {

Please use python3Packages.buildPythonApplication. See the nixpkgs manual.
