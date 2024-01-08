From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libsForQt5.kpmcore, partition-manager: move to applications/kde
Date: Mon, 08 Jan 2024 07:26:42 +0000
Message-ID: <279422.rc1444239507@nixpkgs.nixlore.dev>
In-Reply-To: <279422.patch.e10c14a05bb4@nixpkgs.nixlore.dev>
References: <279422@nixpkgs.nixlore.dev> <279422.patch.e10c14a05bb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279422#discussion_r1444239507
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/qt5-packages.nix b/pkgs/top-level/qt5-packages.nix
> @@ -164,8 +164,6 @@ in (noExtraAttrs (kdeFrameworks // plasmaMobileGear // plasma5 // plasma5.thirdP
>  
>    libqaccessibilityclient = callPackage ../development/libraries/libqaccessibilityclient { };
>  
> -  kpmcore = callPackage ../development/libraries/kpmcore { };

And this should probably stay as an alias because other things might be using it.
