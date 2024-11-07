From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcptrace: init at 6.6.7
Date: Thu, 07 Nov 2024 07:01:54 +0000
Message-ID: <285606.rc1832154438@nixpkgs.nixlore.dev>
In-Reply-To: <285606.rc1826168822@nixpkgs.nixlore.dev>
References: <285606@nixpkgs.nixlore.dev> <285606.rc1826168822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285606#discussion_r1832154438
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tc/tcptrace/package.nix b/pkgs/by-name/tc/tcptrace/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +        "mirror://debian/pool/main/t/tcptrace/tcptrace_${final.version}.orig.tar.gz"
> +      ];
> +      hash = "sha256-YzgKQFGTPKCJeUdqnfxvlZMIvJ9g1FJVIC44jrVpEL0=";
> +    })
> +    (fetchurl {
> +      url = "mirror://debian/pool/main/t/tcptrace/tcptrace_6.6.7-6.debian.tar.xz";
> +      hash = "sha256-8rkwzdXcDOc3kACvrlyTQsnSw6AJgy6xA0YrECu63gY=";
> +    })

Oh, I must have missed that. Nevermind
