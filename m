From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libsForQt5.kpmcore, partition-manager: move to applications/kde
Date: Mon, 08 Jan 2024 07:26:25 +0000
Message-ID: <279422.rc1444239302@nixpkgs.nixlore.dev>
In-Reply-To: <279422.patch.788c45eb575e@nixpkgs.nixlore.dev>
References: <279422@nixpkgs.nixlore.dev> <279422.patch.788c45eb575e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279422#discussion_r1444239302
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9858,7 +9858,7 @@ with pkgs;
>  
>    krakenx = callPackage ../tools/system/krakenx { };
>  
> -  partition-manager = libsForQt5.callPackage ../tools/misc/partition-manager { };
> +  partition-manager = libsForQt5.partitionmanager;

Should probably go to aliases.nix now
