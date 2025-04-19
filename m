From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pocket-id: 0.47.0 -> 0.48.0
Date: Sat, 19 Apr 2025 06:50:03 +0000
Message-ID: <399817.rc2051413853@nixpkgs.nixlore.dev>
In-Reply-To: <399817.rc2051012719@nixpkgs.nixlore.dev>
References: <399817@nixpkgs.nixlore.dev> <399817.rc2051012719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399817#discussion_r2051413853
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/pocket-id/package.nix b/pkgs/by-name/po/pocket-id/package.nix
> @@ -70,7 +69,7 @@ let
>    });
>  
>  in
> -stdenvNoCC.mkDerivation rec {

I think maybe it's better if you fix overriding in a separate pr, I'm traveling today and it would be good to get this out because of the bug in 0.47 that's hitting unstable now?
