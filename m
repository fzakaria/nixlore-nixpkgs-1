From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.openusd: fix build
Date: Mon, 04 Nov 2024 04:59:53 +0000
Message-ID: <351902.rc1827195434@nixpkgs.nixlore.dev>
In-Reply-To: <351902.rc1827073331@nixpkgs.nixlore.dev>
References: <351902@nixpkgs.nixlore.dev> <351902.rc1827073331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351902#discussion_r1827195434
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -1212,6 +1212,12 @@ lib.mapAttrs mkLicense ({
>      fullName = "TCL/TK License";
>    };
>  
> +  tost = {
> +    shortName = "TSL";

yes, also from https://forum.aousd.org/t/upcoming-openusd-license-update/1561
