From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] argocd: use finalAttrs pattern and testers.testVersion
Date: Mon, 07 Apr 2025 18:01:59 +0000
Message-ID: <393116.rc2031745533@nixpkgs.nixlore.dev>
In-Reply-To: <393116.patch.ae452f88b586@nixpkgs.nixlore.dev>
References: <393116@nixpkgs.nixlore.dev> <393116.patch.ae452f88b586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393116#discussion_r2031745533
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/argocd/package.nix b/pkgs/by-name/ar/argocd/package.nix
> @@ -54,7 +54,7 @@ buildGoModule rec {
>  
>    doInstallCheck = true;
>    installCheckPhase = ''
> -    $out/bin/argocd version --client | grep ${src.rev} > /dev/null

Same here.
