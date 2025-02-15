From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firebase tools: 13.30.0 -> 13.31.2
Date: Sat, 15 Feb 2025 14:26:01 +0000
Message-ID: <382118.rc1957127159@nixpkgs.nixlore.dev>
In-Reply-To: <382118.patch.68fbe42a2c63@nixpkgs.nixlore.dev>
References: <382118@nixpkgs.nixlore.dev> <382118.patch.68fbe42a2c63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382118#discussion_r1957127159
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firebase-tools/package.nix b/pkgs/by-name/fi/firebase-tools/package.nix
> @@ -35,6 +36,8 @@ buildNpmPackage rec {
>      PUPPETEER_SKIP_DOWNLOAD = true;
>    };
>  
> +  passthru.updateScript = nix-update-script { };

This is unnecessary, r-ryantm can handle updates without an explicit update script.
