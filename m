From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vaultwarden: 1.33.2 -> 1.34.1
Date: Tue, 27 May 2025 16:06:14 +0000
Message-ID: <411444.rc2109617563@nixpkgs.nixlore.dev>
In-Reply-To: <411444@nixpkgs.nixlore.dev>
References: <411444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411444#discussion_r2109617563
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vaultwarden/apply_patches.sh b/pkgs/by-name/va/vaultwarden/apply_patches.sh
> @@ -0,0 +1,71 @@
> +#!/usr/bin/env bash
> +# This file was copied from upstream before it got deleted
> +# https://github.com/dani-garcia/bw_web_builds/blob/d725e0a2bc9db5d4842b8303543886a75dca004e/scripts%2Fapply_patches.sh

Why not use fetchurl?
And why did upstream delete it?
