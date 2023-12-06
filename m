From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Arcan updates
Date: Wed, 06 Dec 2023 01:21:47 +0000
Message-ID: <270301.rc1416510570@nixpkgs.nixlore.dev>
In-Reply-To: <270301.rc1416497863@nixpkgs.nixlore.dev>
References: <270301@nixpkgs.nixlore.dev> <270301.rc1416497863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270301#discussion_r1416510570
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pipeworld/package.nix b/pkgs/by-name/pi/pipeworld/package.nix
> @@ -5,13 +5,13 @@
>  
>  stdenvNoCC.mkDerivation (finalPackages: {
>    pname = "pipeworld";
> -  version = "unstable-2023-03-02";
> +  version = "unstable-2023-02-05";

It is an error, to be honest. The previous version should be 2023-**02-03** not 2023-**03-02**.
