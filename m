From: "afermg" <afermg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pynng: init at 0.8.1-unstable-2025-05-14
Date: Thu, 03 Jul 2025 20:40:05 +0000
Message-ID: <420566.rc2183710886@nixpkgs.nixlore.dev>
In-Reply-To: <420566.rc2183638302@nixpkgs.nixlore.dev>
References: <420566@nixpkgs.nixlore.dev> <420566.rc2183638302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420566#discussion_r2183710886
X-GitHub-Login: afermg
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

I updated the title to match the correct date, but I'm unsure as to what do you mean by "should be the `0-unstable-...`". Is this python3Packages.pynng: `init at 0.8.1` following the [convention](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#commit-conventions). Hopefully that is correct.
