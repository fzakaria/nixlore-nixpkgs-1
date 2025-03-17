From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] scipoptsuite: init at 9.2.1
Date: Mon, 17 Mar 2025 09:25:56 +0000
Message-ID: <374527.rc1998307079@nixpkgs.nixlore.dev>
In-Reply-To: <374527.rc1996759347@nixpkgs.nixlore.dev>
References: <374527@nixpkgs.nixlore.dev> <374527.rc1996759347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374527#discussion_r1998307079
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scipopt-soplex/package.nix b/pkgs/by-name/sc/scipopt-soplex/package.nix
> @@ -18,12 +22,20 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    nativeBuildInputs = [ cmake ];
>  
> +  buildInputs = [

Good, thank you.
We usually try to build fully-featured packages by default :+1:
