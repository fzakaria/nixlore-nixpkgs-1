From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] softmaker-office-nx: init at 1222
Date: Thu, 19 Dec 2024 15:05:14 +0000
Message-ID: <366490.rc1892420870@nixpkgs.nixlore.dev>
In-Reply-To: <366490.rc1891602112@nixpkgs.nixlore.dev>
References: <366490@nixpkgs.nixlore.dev> <366490.rc1891602112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366490#discussion_r1892420870
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14958,7 +14958,9 @@ with pkgs;
>  
>    smtube = libsForQt5.callPackage ../applications/video/smtube { };
>  
> -  softmaker-office = callPackage ../applications/office/softmaker/softmaker_office.nix { };
> +  softmaker-office-nx = callPackage ../applications/office/softmaker/softmaker-office-nx.nix { };

Check out https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#recommendation-for-new-packages-with-multiple-versions
