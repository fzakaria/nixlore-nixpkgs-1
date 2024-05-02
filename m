From: "sertel" <sertel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] adding coqPackages.ssprove
Date: Thu, 02 May 2024 13:16:10 +0000
Message-ID: <306981.rc1587618832@nixpkgs.nixlore.dev>
In-Reply-To: <306981.rc1587555098@nixpkgs.nixlore.dev>
References: <306981@nixpkgs.nixlore.dev> <306981.rc1587555098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306981#discussion_r1587618832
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

I'm a bit puzzled now.
I was aware of this list but do not know how to proceed here. I can take care of the maintenance of the SSProve derivation. What would be the proper steps now? Should I insert myself into the maintainers list?

It would also be ok for me if somebody of you wants to take care of this derivation.
