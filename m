From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/documentation: add option to disable redirects
Date: Sat, 31 May 2025 21:04:45 +0000
Message-ID: <412731.rc2118250252@nixpkgs.nixlore.dev>
In-Reply-To: <412731.rc2118156480@nixpkgs.nixlore.dev>
References: <412731@nixpkgs.nixlore.dev> <412731.rc2118156480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412731#discussion_r2118250252
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/documentation.nix b/nixos/modules/misc/documentation.nix
> @@ -353,6 +354,14 @@ in
>          '';
>        };
>  
> +      nixos.disableRedirects = mkOption {

I guess to match the other global-to-nixos options?
