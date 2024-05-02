From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] adding coqPackages.ssprove
Date: Thu, 02 May 2024 13:01:53 +0000
Message-ID: <306981.rc1587600291@nixpkgs.nixlore.dev>
In-Reply-To: <306981.rc1587555098@nixpkgs.nixlore.dev>
References: <306981@nixpkgs.nixlore.dev> <306981.rc1587555098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306981#discussion_r1587600291
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/ssprove/default.nix b/pkgs/development/coq-modules/ssprove/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +                           mathcomp-analysis
> +                           extructures
> +                           deriving];
> +
> +  meta = with lib; {
> +    description = "SSProve: A Foundational Framework for Modular Cryptographic Proofs in Coq";
> +    license = licenses.mit;
> +    maintainers = [ "Philipp Haselwarter <philipp@haselwarter.org>" ];

This is the maintainer of the derivation in `nixpkgs` (https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md#definition-and-role-of-the-maintainer). The expected structure is documented there: https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix#L4-L15
