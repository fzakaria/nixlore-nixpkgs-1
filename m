From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typstyle: 0.13.7 -> 0.13.8
Date: Wed, 21 May 2025 15:48:47 +0000
Message-ID: <409453.rc2100631174@nixpkgs.nixlore.dev>
In-Reply-To: <409453.rc2100600871@nixpkgs.nixlore.dev>
References: <409453@nixpkgs.nixlore.dev> <409453.rc2100600871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409453#discussion_r2100631174
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typstyle/package.nix b/pkgs/by-name/ty/typstyle/package.nix
> @@ -36,7 +36,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    };
>  
>    meta = {
> -    changelog = "https://github.com/Enter-tainer/typstyle/blob/v${finalAttrs.version}/CHANGELOG.md";

If you override the version then the changelog link should be updated as well.
