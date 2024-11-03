From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.openusd: fix build
Date: Sun, 03 Nov 2024 21:50:45 +0000
Message-ID: <351902.rc1827074155@nixpkgs.nixlore.dev>
In-Reply-To: <351902.rc1827073729@nixpkgs.nixlore.dev>
References: <351902@nixpkgs.nixlore.dev> <351902.rc1827073729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351902#discussion_r1827074155
X-GitHub-Login: nyabinary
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

> If this is the only project which uses this license (as evidenced by the fact that it's only available in their source repo), I think it'd be better to just have it as a custom license in `meta.license` without adding it to `lib.licenses`.

TBF they could use it for future projects as well (Pixar, I mean), but yeah.
