From: "itepastra" <itepastra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kitsas: 4.0.5 -> 5.7
Date: Tue, 29 Oct 2024 09:23:46 +0000
Message-ID: <347308.rc1820419721@nixpkgs.nixlore.dev>
In-Reply-To: <347308.rc1819994649@nixpkgs.nixlore.dev>
References: <347308@nixpkgs.nixlore.dev> <347308.rc1819994649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347308#discussion_r1820419721
X-GitHub-Login: itepastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -30492,7 +30492,7 @@ with pkgs;
>  
>    kile = callPackage ../applications/editors/kile { };
>  
> -  kitsas = libsForQt5.callPackage ../applications/office/kitsas { };
> +  kitsas = qt6Packages.callPackage ../applications/office/kitsas { };

I've made it depend on qt6 instead, moved it to by-name and I've optionally enabled qtwayland for linux.
