From: "vinnymeller" <vinnymeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jikken: init at 0.7.1
Date: Thu, 02 May 2024 18:17:10 +0000
Message-ID: <305885.rc1588103914@nixpkgs.nixlore.dev>
In-Reply-To: <305885.rc1588007512@nixpkgs.nixlore.dev>
References: <305885@nixpkgs.nixlore.dev> <305885.rc1588007512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305885#discussion_r1588103914
X-GitHub-Login: vinnymeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ji/jikken/package.nix b/pkgs/by-name/ji/jikken/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +      openssl
> +    ]
> +    ++ lib.optionals stdenv.isDarwin [
> +      darwin.apple_sdk.frameworks.IOKit
> +      darwin.apple_sdk.frameworks.Security
> +    ];
> +
> +  passthru.updateScript = nix-update-script {};

oh interesting. i've updated my formatter to use this for the future :slightly_smiling_face:
