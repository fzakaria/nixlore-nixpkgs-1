From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] golly: fix build on darwin
Date: Wed, 21 May 2025 19:19:23 +0000
Message-ID: <409514.rc2101001808@nixpkgs.nixlore.dev>
In-Reply-To: <409514.rc2100991731@nixpkgs.nixlore.dev>
References: <409514@nixpkgs.nixlore.dev> <409514.rc2100991731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409514#discussion_r2101001808
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/golly/default.nix b/pkgs/applications/science/misc/golly/default.nix
> @@ -64,11 +86,14 @@ stdenv.mkDerivation rec {
>      cp -r ../{Help,Patterns,Scripts,Rules} "$out/share/golly"
>    '';
>  
> -  meta = {
> +  meta = with lib; {

Ok
