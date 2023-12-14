From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python311Packages.awkward: 2.4.10 -> 2.5.0
Date: Thu, 14 Dec 2023 20:55:46 +0000
Message-ID: <267964.rc1427274282@nixpkgs.nixlore.dev>
In-Reply-To: <267964.patch.094fc98a4c5a@nixpkgs.nixlore.dev>
References: <267964@nixpkgs.nixlore.dev> <267964.patch.094fc98a4c5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267964#discussion_r1427274282
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/coffea/default.nix b/pkgs/development/python-modules/coffea/default.nix
> @@ -31,20 +31,19 @@
>  
>  buildPythonPackage rec {
>    pname = "coffea";
> -  version = "2023.10.0.rc1";
> +  version = "2023.12.0.rc1";

2023.12.0 (not rc!) had just been released
https://github.com/CoffeaTeam/coffea/releases/tag/v2023.12.0
