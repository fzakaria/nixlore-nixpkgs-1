From: "DynamicGoose" <DynamicGoose@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cascadia-code: add useVariableFont option
Date: Wed, 19 Mar 2025 17:16:50 +0000
Message-ID: <391207.rc2003868336@nixpkgs.nixlore.dev>
In-Reply-To: <391207.rc2003420682@nixpkgs.nixlore.dev>
References: <391207@nixpkgs.nixlore.dev> <391207.rc2003420682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391207#discussion_r2003868336
X-GitHub-Login: DynamicGoose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cascadia-code/package.nix b/pkgs/by-name/ca/cascadia-code/package.nix
> @@ -18,7 +19,9 @@ stdenvNoCC.mkDerivation rec {
>      runHook preInstall
>  
>      install -Dm644 otf/static/*.otf -t $out/share/fonts/opentype

done.
