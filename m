From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python312Packages.blessings: drop
Date: Thu, 22 Aug 2024 14:33:33 +0000
Message-ID: <336152.rc1727179039@nixpkgs.nixlore.dev>
In-Reply-To: <336152.patch.83d7278d8f04@nixpkgs.nixlore.dev>
References: <336152@nixpkgs.nixlore.dev> <336152.patch.83d7278d8f04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336152#discussion_r1727179039
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1522,6 +1522,7 @@ mapAliases ({
>    ### V ###
>  
>    v4l_utils = throw "'v4l_utils' has been renamed to/replaced by 'v4l-utils'"; # Converted to throw 2023-09-10
> +  validphys2 = throw "validphys2 has been removed, since it has a broken dependency that was removed"; # Added 2024-08-21

same here
