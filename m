From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.macholib: init at 1.16.3
Date: Sat, 28 Sep 2024 06:50:42 +0000
Message-ID: <344926.rc1779379748@nixpkgs.nixlore.dev>
In-Reply-To: <344926.rc1779338733@nixpkgs.nixlore.dev>
References: <344926@nixpkgs.nixlore.dev> <344926.rc1779338733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344926#discussion_r1779379748
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/macholib/default.nix b/pkgs/development/python-modules/macholib/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  dependencies =
> +    [
> +      altgraph
> +    ]
> +    ++ lib.optionals (pythonOlder "3.11") [
> +      typing-extensions
> +    ];
> +  __darwinAllowLocalNetworking = true;

It was needed for pypi but it's not needed anymore.
