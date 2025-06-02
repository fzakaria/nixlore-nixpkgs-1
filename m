From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluent-bit: 3.2.6 -> 4.0.3
Date: Mon, 02 Jun 2025 16:35:59 +0000
Message-ID: <413231.rc2121658716@nixpkgs.nixlore.dev>
In-Reply-To: <413231.patch.cd90fbd9ccfa@nixpkgs.nixlore.dev>
References: <413231@nixpkgs.nixlore.dev> <413231.patch.cd90fbd9ccfa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413231#discussion_r2121658716
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fluent-bit/package.nix b/pkgs/by-name/fl/fluent-bit/package.nix
> @@ -5,37 +5,36 @@
> [...]
>    luajit,
>    nix-update-script,
>    nixosTests,
> +  msgpack-c,
>    openssl,
>    pkg-config,
>    rdkafka,
> +  sqlite,

Nit: Sort collection elements in alphabetical order.
