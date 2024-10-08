From: "marijanp" <marijanp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] golem: init at 1.0.26
Date: Tue, 08 Oct 2024 20:48:45 +0000
Message-ID: <344289.rc1792491496@nixpkgs.nixlore.dev>
In-Reply-To: <344289.rc1792322397@nixpkgs.nixlore.dev>
References: <344289@nixpkgs.nixlore.dev> <344289.rc1792322397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344289#discussion_r1792491496
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/golem/package.nix b/pkgs/by-name/go/golem/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  ];
> +  buildInputs =
> +    [
> +      fontconfig
> +      openssl.dev
> +    ]
> +    ++ lib.optionals stdenv.isDarwin [
> +      #darwin.apple_sdk.frameworks.SystemConfiguration

I have no mac, so I left this here for reference and someone to try it out as I assume it won't build without some platform specific dependencies.
