From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] adding coqPackages.ssprove
Date: Fri, 03 May 2024 05:02:30 +0000
Message-ID: <306981.rc1588708878@nixpkgs.nixlore.dev>
In-Reply-To: <306981.rc1587555098@nixpkgs.nixlore.dev>
References: <306981@nixpkgs.nixlore.dev> <306981.rc1587555098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306981#discussion_r1588708878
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

You can just remove the `maintainers` field. Or put yourself in:

~~~
maintainers = [ { name = "Sebastian"; github = "sertel"; } ];
~~~
