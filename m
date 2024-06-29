From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nodejs: fix sandboxed build on darwin
Date: Sat, 29 Jun 2024 09:21:28 +0000
Message-ID: <262124.rc1659680061@nixpkgs.nixlore.dev>
In-Reply-To: <262124.rc1659382017@nixpkgs.nixlore.dev>
References: <262124@nixpkgs.nixlore.dev> <262124.rc1659382017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262124#discussion_r1659680061
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/gyp-patches.nix b/pkgs/development/web/nodejs/gyp-patches.nix
> @@ -0,0 +1,22 @@
> +{ fetchpatch }:
> +let
> +  name = "gyp-darwin-sandbox.patch";
> +  url = "https://web.archive.org/web/20240506065753/https://github.com/nodejs/gyp-next/pull/216.patch";

Let's use the commit URL instead, the PR might get deleted or whatnot, and the actual commit that landed is what we should be fetching anyway.
