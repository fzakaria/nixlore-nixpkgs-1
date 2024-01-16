From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dpp: init at 10.0.29
Date: Tue, 16 Jan 2024 16:32:16 +0000
Message-ID: <281320.rc1453679264@nixpkgs.nixlore.dev>
In-Reply-To: <281320.r1824070216@nixpkgs.nixlore.dev>
References: <281320@nixpkgs.nixlore.dev> <281320.r1824070216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281320#discussion_r1453679264
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/dpp/default.nix b/pkgs/development/libraries/dpp/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    "-DOPENSSL_INCLUDE_DIR=${openssl.dev}/include"
> +  ];
> +
> +  meta = {
> +    description = "D++ Discord C++ Library";
> +    homepage = "https://github.com/brainboxdotcc/DPP";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ renato ];

This should be you.
