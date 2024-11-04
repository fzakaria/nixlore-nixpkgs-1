From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.openusd: fix build
Date: Mon, 04 Nov 2024 05:06:03 +0000
Message-ID: <351902.rc1827198063@nixpkgs.nixlore.dev>
In-Reply-To: <351902.rc1827073331@nixpkgs.nixlore.dev>
References: <351902@nixpkgs.nixlore.dev> <351902.rc1827073331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351902#discussion_r1827198063
X-GitHub-Login: Atemu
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

This defaults to the license attr name, so simply remove it.
