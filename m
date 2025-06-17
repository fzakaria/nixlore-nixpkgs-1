From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_20: use stable URL for GYP patches
Date: Tue, 17 Jun 2025 19:04:25 +0000
Message-ID: <417612.rc2152982615@nixpkgs.nixlore.dev>
In-Reply-To: <417612.patch.998e9f016173@nixpkgs.nixlore.dev>
References: <417612@nixpkgs.nixlore.dev> <417612.patch.998e9f016173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417612#discussion_r2152982615
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/gyp-patches.nix b/pkgs/development/web/nodejs/gyp-patches.nix
> @@ -1,22 +1,29 @@
> [...]
> +}:
>  let
> -  name = "gyp-darwin-sandbox.patch";
> -  url = "https://github.com/nodejs/gyp-next/commit/706d04aba5bd18f311dc56f84720e99f64c73466.patch";
> +  url = "https://github.com/nodejs/gyp-next/commit/706d04aba5bd18f311dc56f84720e99f64c73466.patch?full_index=1";
>  in
> -[
> +[ ]

Why this?
