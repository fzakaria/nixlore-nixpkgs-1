From: "afermg" <afermg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pynng: init at 0.8.1-unstable-2025-05-14
Date: Mon, 07 Jul 2025 15:16:27 +0000
Message-ID: <420566.rc2190380508@nixpkgs.nixlore.dev>
In-Reply-To: <420566.rc2186993437@nixpkgs.nixlore.dev>
References: <420566@nixpkgs.nixlore.dev> <420566.rc2186993437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420566#discussion_r2190380508
X-GitHub-Login: afermg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pynng/default.nix b/pkgs/development/python-modules/pynng/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +  };
> +
> +  mbedtls = fetchFromGitHub {
> +    owner = "ARMmbed";
> +    repo = "mbedtls";
> +    rev = "v3.5.1";
> +    sha256 = "sha256-HxsHcGbSExp1aG5yMR/J3kPL4zqnmNoN5T5wfV3APaw=";
> +  };

I used [this](https://github.com/afermg/pynng/blob/master/flake.nix) flake to ensure that the package is installed and manually ran tests and checked functionality.

Yes, they are tags. 

Apologies for not adding to top level. I have now followed [this](https://github.com/NixOS/nixpkgs/pull/423117/commits) example and added it.
