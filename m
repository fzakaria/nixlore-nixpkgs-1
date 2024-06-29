From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nodejs: fix sandboxed build on darwin
Date: Sat, 29 Jun 2024 03:35:01 +0000
Message-ID: <262124.rc1659508388@nixpkgs.nixlore.dev>
In-Reply-To: <262124.rc1659382017@nixpkgs.nixlore.dev>
References: <262124@nixpkgs.nixlore.dev> <262124.rc1659382017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262124#discussion_r1659508388
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/gyp-patches.nix b/pkgs/development/web/nodejs/gyp-patches.nix
> @@ -0,0 +1,22 @@
> +{ fetchpatch }:
> +let
> +  name = "gyp-darwin-sandbox.patch";
> +  url = "https://web.archive.org/web/20240506065753/https://github.com/nodejs/gyp-next/pull/216.patch";

Changed to the [PR patch URL](https://github.com/nodejs/gyp-next/pull/216.patch) that AFAIK has stable content after merge. Also updated to use `fetchpatch2`.
