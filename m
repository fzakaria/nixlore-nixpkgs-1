From: "henrirosten" <henrirosten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sbomnix: 1.4.5 -> 1.6.1
Date: Wed, 03 Apr 2024 10:09:24 +0000
Message-ID: <299429.rc1549410400@nixpkgs.nixlore.dev>
In-Reply-To: <299429.rc1547804883@nixpkgs.nixlore.dev>
References: <299429@nixpkgs.nixlore.dev> <299429.rc1547804883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299429#discussion_r1549410400
X-GitHub-Login: henrirosten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sbomnix/default.nix b/pkgs/tools/security/sbomnix/default.nix
> @@ -1,53 +1,209 @@
> [...]
> +      networkx
> +      pygraphviz
> +      pandas
> +    ];
> +  };
> +
> +  # https://github.com/thombashi/df-diskcache (not available in nixpkgs)
> +  dfdiskcache = python.pkgs.buildPythonPackage rec {

Fixed in https://github.com/NixOS/nixpkgs/pull/299429/commits/71bfec68d781bfef459fb1f5e818d8c70eed6a2b
