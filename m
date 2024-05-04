From: "momeemt" <momeemt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dummyhttp: init at 1.0.3
Date: Sat, 04 May 2024 15:26:49 +0000
Message-ID: <308567.rc1590006164@nixpkgs.nixlore.dev>
In-Reply-To: <308567.rc1589954078@nixpkgs.nixlore.dev>
References: <308567@nixpkgs.nixlore.dev> <308567.rc1589954078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308567#discussion_r1590006164
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/dummyhttp/package.nix b/pkgs/by-name/du/dummyhttp/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  cargoHash = "sha256-JkA0qW/MQH+XmiD9eiT0s70HxNNYyk9ecBo4k5nUF10=";
> +
> +  meta = with lib; {
> +    description = "Super simple HTTP server that replies a fixed body with a fixed response code";
> +    homepage = "https://github.com/svenstaro/dummyhttp";
> +    license = with licenses; [ mit ];
> +    maintainers = with maintainers; [ ];

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes

> `meta.maintainers` must be set for new packages.

Nixpkgs requests to add maintainer name to `meta.maintainers`.
