From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mugshot: init at 0.4.3
Date: Mon, 11 Dec 2023 13:09:16 +0000
Message-ID: <273370.rc1422445942@nixpkgs.nixlore.dev>
In-Reply-To: <273370.patch.e6db4b5dd501@nixpkgs.nixlore.dev>
References: <273370@nixpkgs.nixlore.dev> <273370.patch.e6db4b5dd501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273370#discussion_r1422445942
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24094,6 +24094,8 @@ with pkgs;
>  
>    mueval = callPackage ../development/tools/haskell/mueval { };
>  
> +  mugshot = callPackage ../os-specific/linux/mugshot { };

Use pkgs/by-name hierarchy
