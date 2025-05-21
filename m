From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typstyle: 0.13.7 -> 0.13.8
Date: Wed, 21 May 2025 18:14:39 +0000
Message-ID: <409453.rc2100900148@nixpkgs.nixlore.dev>
In-Reply-To: <409453.rc2100600871@nixpkgs.nixlore.dev>
References: <409453@nixpkgs.nixlore.dev> <409453.rc2100600871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409453#discussion_r2100900148
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typstyle/package.nix b/pkgs/by-name/ty/typstyle/package.nix
> @@ -36,7 +36,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    };
>  
>    meta = {
> -    changelog = "https://github.com/Enter-tainer/typstyle/blob/v${finalAttrs.version}/CHANGELOG.md";

OK I just see that you removed the prefix `v`. OK I understand, it is to avoid having at two places the same pattern. Good for me.
