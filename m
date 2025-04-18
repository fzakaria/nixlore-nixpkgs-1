From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pocket-id: 0.47.0 -> 0.48.0
Date: Fri, 18 Apr 2025 19:06:54 +0000
Message-ID: <399817.rc2051012719@nixpkgs.nixlore.dev>
In-Reply-To: <399817.patch.ad7a36c51e2c@nixpkgs.nixlore.dev>
References: <399817@nixpkgs.nixlore.dev> <399817.patch.ad7a36c51e2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399817#discussion_r2051012719
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/pocket-id/package.nix b/pkgs/by-name/po/pocket-id/package.nix
> @@ -70,7 +69,7 @@ let
>    });
>  
>  in
> -stdenvNoCC.mkDerivation rec {

Please don't just remove the `rec`, it was added to make overriding easier. You can replace it with the `finalAttrs` pattern if you wish.
