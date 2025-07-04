From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pynng: init at 0.8.1-unstable-2025-05-14
Date: Fri, 04 Jul 2025 06:28:13 +0000
Message-ID: <420566.rc2184523647@nixpkgs.nixlore.dev>
In-Reply-To: <420566.rc2183638302@nixpkgs.nixlore.dev>
References: <420566@nixpkgs.nixlore.dev> <420566.rc2183638302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420566#discussion_r2184523647
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pynng/default.nix b/pkgs/development/python-modules/pynng/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +    repo = "mbedtls";
> +    rev = "v3.5.1";
> +    sha256 = "sha256-HxsHcGbSExp1aG5yMR/J3kPL4zqnmNoN5T5wfV3APaw=";
> +  };
> +in
> +buildPythonPackage rec {
> +  pname = "pynng";
> +  version = "0.8.1";

Sorry, I was unclear, hopefully https://github.com/NixOS/nixpkgs/pull/420566/files#r2184523254 is clearer?
