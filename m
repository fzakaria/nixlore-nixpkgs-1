From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-machete: 3.17.9 -> 3.20.0
Date: Wed, 22 Nov 2023 18:51:14 +0000
Message-ID: <269249.rc1402559871@nixpkgs.nixlore.dev>
In-Reply-To: <269249.rc1402526736@nixpkgs.nixlore.dev>
References: <269249@nixpkgs.nixlore.dev> <269249.rc1402526736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269249#discussion_r1402559871
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-machete/default.nix b/pkgs/applications/version-management/git-machete/default.nix
> @@ -8,17 +8,18 @@
>  , nix-update-script
>  , testers
>  , git-machete
> +, zsh

Ah, that's a left-over from my trying to get it working. I've removed it. Thanks!
