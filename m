From: "Tochiaha" <Tochiaha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eyewitness: init at 20230525.1
Date: Tue, 14 May 2024 04:04:53 +0000
Message-ID: <308431.rc1599347343@nixpkgs.nixlore.dev>
In-Reply-To: <308431.rc1599246260@nixpkgs.nixlore.dev>
References: <308431@nixpkgs.nixlore.dev> <308431.rc1599246260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308431#discussion_r1599347343
X-GitHub-Login: Tochiaha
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

specified pyproject = false;
