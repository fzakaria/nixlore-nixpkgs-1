From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pdoc: 14.1.0 -> 14.2.0
Date: Wed, 10 Jan 2024 20:11:46 +0000
Message-ID: <274521.rc1447917830@nixpkgs.nixlore.dev>
In-Reply-To: <274521.rc1447328154@nixpkgs.nixlore.dev>
References: <274521@nixpkgs.nixlore.dev> <274521.rc1447328154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274521#discussion_r1447917830
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pdoc-pyo3-sample-library/default.nix b/pkgs/development/python-modules/pdoc-pyo3-sample-library/default.nix
> @@ -39,5 +40,6 @@ buildPythonPackage rec {
>      homepage = "https://github.com/mitmproxy/pdoc-pyo3-sample-library";
>      license = lib.licenses.mit;
>      maintainers = [ lib.maintainers.pbsds ];
> +    broken = stdenv.isDarwin; # -liconv

Huh, TIL about `darwin.libiconv`
