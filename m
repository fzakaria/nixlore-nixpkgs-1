From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.openusd: fix build
Date: Sun, 03 Nov 2024 21:58:20 +0000
Message-ID: <351902.rc1827075421@nixpkgs.nixlore.dev>
In-Reply-To: <351902.rc1827073729@nixpkgs.nixlore.dev>
References: <351902@nixpkgs.nixlore.dev> <351902.rc1827073729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351902#discussion_r1827075421
X-GitHub-Login: amarshall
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
> +    fullName = "Tomorrow Open Source License";
> +    url = "https://github.com/PixarAnimationStudios/OpenUSD/blob/release/LICENSE.txt";

They already use it for others (e.g. opensubdiv), it’s just labelled as “Modified Apache 2.0 License” instead of the new name they made because Apache seemingly didn’t like them using a modified version with their name https://forum.aousd.org/t/upcoming-openusd-license-update/1561.
