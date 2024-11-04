From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.openusd: fix build
Date: Mon, 04 Nov 2024 05:03:28 +0000
Message-ID: <351902.rc1827196966@nixpkgs.nixlore.dev>
In-Reply-To: <351902.rc1827073331@nixpkgs.nixlore.dev>
References: <351902@nixpkgs.nixlore.dev> <351902.rc1827073331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351902#discussion_r1827196966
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

Oh, yes I see that now. This is a typo I think and should either be "TOST" or removed
