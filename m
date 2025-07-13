From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] graalvm-oracle: 23.0.2 -> 24
Date: Sun, 13 Jul 2025 23:38:46 +0000
Message-ID: <423088.rc2203628292@nixpkgs.nixlore.dev>
In-Reply-To: <423088.rc2203582557@nixpkgs.nixlore.dev>
References: <423088@nixpkgs.nixlore.dev> <423088.rc2203582557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423088#discussion_r2203628292
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/graalvm/graalvm-oracle/default.nix b/pkgs/development/compilers/graalvm/graalvm-oracle/default.nix
> @@ -4,12 +4,12 @@
>    fetchurl,
>    graalvmPackages,
>    useMusl ? false,
> -  version ? "23",
> +  version ? "24",

That makes sense. But maybe once we get to 25, we can keep that as the default until 29 is released.
