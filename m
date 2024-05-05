From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nodejs: fix sandboxed build on darwin
Date: Sun, 05 May 2024 09:42:21 +0000
Message-ID: <262124.rc1590265209@nixpkgs.nixlore.dev>
In-Reply-To: <262124.rc1539233089@nixpkgs.nixlore.dev>
References: <262124@nixpkgs.nixlore.dev> <262124.rc1539233089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262124#discussion_r1590265209
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/gyp-patches.nix b/pkgs/development/web/nodejs/gyp-patches.nix
> @@ -0,0 +1,21 @@
> +{ fetchpatch }:
> +let
> +  name = "darwin-sandbox.patch";
> +  url = "https://github.com/nodejs/gyp-next/pull/216.patch";

> I don’t think GitHub would keep this commit for a long time if I force push to the Node.js PR branch (e.g. to rebase it), so I’d rather wait for PR to be merged (so we can use PR patch URL), or bundle the patch in Nixpkgs PR.

It normally does. In case of doubt, we can use a link from web.archive.org. It's just too much to carry a 207-line patch that might subject to upstream changes in Nixpkgs.
