From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cliflux: init at 1.8.0
Date: Fri, 21 Mar 2025 02:02:14 +0000
Message-ID: <391697.rc2006725543@nixpkgs.nixlore.dev>
In-Reply-To: <391697.rc2006714270@nixpkgs.nixlore.dev>
References: <391697@nixpkgs.nixlore.dev> <391697.rc2006714270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391697#discussion_r2006725543
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cliflux/package.nix b/pkgs/by-name/cl/cliflux/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  buildInputs =
> +    [
> +      openssl
> +    ]
> +    ++ lib.optionals stdenv.isDarwin [
> +      darwin.apple_sdk.frameworks.Security
> +      darwin.apple_sdk.frameworks.SystemConfiguration

Can you point to the new syntax? I'm not that familiar with MacOS, just used nix-init.
