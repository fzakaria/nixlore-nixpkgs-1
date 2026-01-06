From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] basicswap: init at 0.14.3
Date: Tue, 06 Jan 2026 21:51:37 +0000
Message-ID: <297134.rc2666409296@nixpkgs.nixlore.dev>
In-Reply-To: <297134.patch.e49163e2aaad@nixpkgs.nixlore.dev>
References: <297134@nixpkgs.nixlore.dev> <297134.patch.e49163e2aaad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297134#discussion_r2666409296
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/basicswap/package.nix b/pkgs/by-name/ba/basicswap/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +  ];
> +
> +  dependencies = with python3Packages; [
> +    coincurve-anonswap
> +    wheel
> +    pyzmq
> +    protobuf
> +    sqlalchemy_1_4

You have to use `python3Packages.overrideScope` instead.
