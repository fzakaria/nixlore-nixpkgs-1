From: "sertel" <sertel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] adding coqPackages.ssprove
Date: Thu, 02 May 2024 12:36:59 +0000
Message-ID: <306981.rc1587564469@nixpkgs.nixlore.dev>
In-Reply-To: <306981.rc1587555098@nixpkgs.nixlore.dev>
References: <306981@nixpkgs.nixlore.dev> <306981.rc1587555098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306981#discussion_r1587564469
X-GitHub-Login: sertel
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

Well, it expects a maintainer but I'm not sure for what.
The nixpgks-etnry or SSProve?
