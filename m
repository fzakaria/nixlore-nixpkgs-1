From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redocly: 1.29.0 -> 1.34.0
Date: Fri, 21 Mar 2025 07:16:29 +0000
Message-ID: <391700.rc2006985745@nixpkgs.nixlore.dev>
In-Reply-To: <391700.patch.a987411223c4@nixpkgs.nixlore.dev>
References: <391700@nixpkgs.nixlore.dev> <391700.patch.a987411223c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391700#discussion_r2006985745
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/redocly/package.nix b/pkgs/by-name/re/redocly/package.nix
> @@ -1,5 +1,6 @@
>  {
>    lib,
> +  pkgs,

Use `nodejs` directly, not through `pkgs`.
