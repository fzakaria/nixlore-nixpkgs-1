From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dpp: init at 10.0.29
Date: Wed, 17 Jan 2024 03:31:28 +0000
Message-ID: <281320.rc1454482284@nixpkgs.nixlore.dev>
In-Reply-To: <281320.patch.57db427b6d89@nixpkgs.nixlore.dev>
References: <281320@nixpkgs.nixlore.dev> <281320.patch.57db427b6d89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281320#discussion_r1454482284
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dp/dpp/package.nix b/pkgs/by-name/dp/dpp/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    "-DOPENSSL_SSL_LIBRARY=${openssl.out}/lib/libssl${libExt}"
> +  ];
> +
> +  meta = {
> +    description = "Discord C++ Library";
> +    homepage = "https://github.com/brainboxdotcc/DPP";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ rgchavezchicoma ];

You have to add yourself to https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix in a separate commit.
