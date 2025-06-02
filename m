From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] duplicati: 2.1.0.2 -> 2.1.0.5
Date: Mon, 02 Jun 2025 09:15:13 +0000
Message-ID: <412906.rc2120535140@nixpkgs.nixlore.dev>
In-Reply-To: <412906.patch.c8ca634107be@nixpkgs.nixlore.dev>
References: <412906@nixpkgs.nixlore.dev> <412906.patch.c8ca634107be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412906#discussion_r2120535140
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/duplicati/package.nix b/pkgs/by-name/du/duplicati/package.nix
> @@ -2,55 +2,75 @@
> [...]
> -  sqlite,
> +  autoPatchelfHook,
> +  gcc-unwrapped,
> +  zlib,
> +  lttng-ust_2_12,
> +  icu,
> +  openssl,
>    makeWrapper,

Use `makeBinaryWrapper` by default?
