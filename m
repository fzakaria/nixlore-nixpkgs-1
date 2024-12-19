From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] softmaker-office-nx: init at 1222
Date: Thu, 19 Dec 2024 10:50:26 +0000
Message-ID: <366490.rc1891607433@nixpkgs.nixlore.dev>
In-Reply-To: <366490.rc1891602112@nixpkgs.nixlore.dev>
References: <366490@nixpkgs.nixlore.dev> <366490.rc1891602112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366490#discussion_r1891607433
X-GitHub-Login: GaetanLepage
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

Yes, I asked in matrix. I'm not sure what to do here.
As the derivation depends on the shared `generic.nix`, it seems weird to split everything apart.
But maybe I missed a smarter design.
