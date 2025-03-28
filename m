From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beekeeper-studio: 5.0.9 -> 5.1.5
Date: Fri, 28 Mar 2025 21:07:07 +0000
Message-ID: <390450.rc2019381413@nixpkgs.nixlore.dev>
In-Reply-To: <390450.patch.5e00f6854497@nixpkgs.nixlore.dev>
References: <390450@nixpkgs.nixlore.dev> <390450.patch.5e00f6854497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390450#discussion_r2019381413
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beekeeper-studio/package.nix b/pkgs/by-name/be/beekeeper-studio/package.nix
> @@ -1,54 +1,127 @@
> [...]
> -  fetchurl,
>    lib,
> -  makeWrapper,
>    stdenv,
> +  fetchurl,
> +  dpkg,
> +  autoPatchelfHook,
> +  makeWrapper,

I would choose `makeBinaryWrapper` next time. It should be the default implementation (based on the doc).
