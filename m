From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blueutil: use the new apple-sdk
Date: Fri, 01 Nov 2024 01:04:08 +0000
Message-ID: <352660.rc1825322459@nixpkgs.nixlore.dev>
In-Reply-To: <352660.rc1825040256@nixpkgs.nixlore.dev>
References: <352660@nixpkgs.nixlore.dev> <352660.rc1825040256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352660#discussion_r1825322459
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blueutil/package.nix b/pkgs/by-name/bl/blueutil/package.nix
> @@ -22,8 +19,7 @@ stdenv.mkDerivation (finalAttrs: {
>    };
>  
>    buildInputs = [
> -    Foundation
> -    IOBluetooth
> +    apple-sdk

don't need to add `apple-sdk` as it is part of the stdenv
