From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] adding coqPackages.ssprove
Date: Thu, 02 May 2024 12:30:06 +0000
Message-ID: <306981.rc1587555098@nixpkgs.nixlore.dev>
In-Reply-To: <306981.patch.e829e10293e7@nixpkgs.nixlore.dev>
References: <306981@nixpkgs.nixlore.dev> <306981.patch.e829e10293e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306981#discussion_r1587555098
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

I’m not sure that a string is expected there.
