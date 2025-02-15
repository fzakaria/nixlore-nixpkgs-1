From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firebase tools: 13.30.0 -> 13.31.2
Date: Sat, 15 Feb 2025 22:23:58 +0000
Message-ID: <382118.rc1957201409@nixpkgs.nixlore.dev>
In-Reply-To: <382118.rc1957127159@nixpkgs.nixlore.dev>
References: <382118@nixpkgs.nixlore.dev> <382118.rc1957127159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382118#discussion_r1957201409
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firebase-tools/package.nix b/pkgs/by-name/fi/firebase-tools/package.nix
> @@ -35,6 +36,8 @@ buildNpmPackage rec {
>      PUPPETEER_SKIP_DOWNLOAD = true;
>    };
>  
> +  passthru.updateScript = nix-update-script { };

Fixed.
