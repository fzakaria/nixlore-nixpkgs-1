From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kdePackages.calligra: 3.2.1 -> 4.0.1
Date: Fri, 27 Sep 2024 19:01:45 +0000
Message-ID: <344930.rc1779035492@nixpkgs.nixlore.dev>
In-Reply-To: <344930.patch.f150e3d3a007@nixpkgs.nixlore.dev>
References: <344930@nixpkgs.nixlore.dev> <344930.patch.f150e3d3a007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344930#discussion_r1779035492
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -28711,8 +28711,6 @@ with pkgs;
>      calicoctl
>      confd-calico;
>  
> -  calligra = libsForQt5.callPackage ../applications/office/calligra { };

Should add an alias to aliases.nix so it doesn't just break people's configs
