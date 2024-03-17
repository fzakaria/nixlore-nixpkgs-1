From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/72] Minimal set of changes to get FreeBSD stdenv building again
Date: Sun, 17 Mar 2024 13:13:10 +0000
Message-ID: <296581.rc1527505844@nixpkgs.nixlore.dev>
In-Reply-To: <296581.patch.3cba71ff8a9f@nixpkgs.nixlore.dev>
References: <296581@nixpkgs.nixlore.dev> <296581.patch.3cba71ff8a9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296581#discussion_r1527505844
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20744,7 +20747,7 @@ with pkgs;
>    cypress = callPackage ../development/web/cypress { };
>  
>    cyrus_sasl = callPackage ../development/libraries/cyrus-sasl {
> -    libkrb5 = if stdenv.isFreeBSD then heimdal else libkrb5;
> +    #libkrb5 = if stdenv.isFreeBSD then heimdal else libkrb5;

If this line is no longer desired, we should just delete it.
