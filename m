From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] storcli: 7.2309.00 -> 7.2904.00, move to by-name
Date: Sat, 13 Apr 2024 12:17:54 +0000
Message-ID: <303694.rc1563988316@nixpkgs.nixlore.dev>
In-Reply-To: <303694.rc1563897647@nixpkgs.nixlore.dev>
References: <303694@nixpkgs.nixlore.dev> <303694.rc1563897647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303694#discussion_r1563988316
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/storcli/package.nix b/pkgs/by-name/st/storcli/package.nix
> @@ -38,15 +39,20 @@ stdenvNoCC.mkDerivation rec {
>    # Not needed because the binary is statically linked
>    dontFixup = true;
>  
> +  doInstallCheck = true;
> +  installCheckPhase = ''

Very nice, I didn't know about this.
