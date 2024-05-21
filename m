From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zotero-beta: 7.0.0-65 -> 7.0.0-83
Date: Tue, 21 May 2024 08:07:38 +0000
Message-ID: <313107.rc1607843960@nixpkgs.nixlore.dev>
In-Reply-To: <313107.patch.573f27b24c65@nixpkgs.nixlore.dev>
References: <313107@nixpkgs.nixlore.dev> <313107.patch.573f27b24c65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313107#discussion_r1607843960
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -35935,8 +35935,6 @@ with pkgs;
>  
>    zotero = callPackage ../applications/office/zotero { };
>  
> -  zotero_7 = callPackage ../applications/office/zotero/zotero_7.nix { };

Please also modify `pkgs/top-level/aliases.nix` to point `zotero_7` to `zotero_beta` in order to avoid breakage
