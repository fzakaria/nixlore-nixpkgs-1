From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libsForQt5.kpmcore, partition-manager: move to applications/kde
Date: Mon, 08 Jan 2024 12:39:11 +0000
Message-ID: <279422.rc1444562494@nixpkgs.nixlore.dev>
In-Reply-To: <279422.rc1444239507@nixpkgs.nixlore.dev>
References: <279422@nixpkgs.nixlore.dev> <279422.rc1444239507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279422#discussion_r1444562494
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/qt5-packages.nix b/pkgs/top-level/qt5-packages.nix
> @@ -164,8 +164,6 @@ in (noExtraAttrs (kdeFrameworks // plasmaMobileGear // plasma5 // plasma5.thirdP
>  
>    libqaccessibilityclient = callPackage ../development/libraries/libqaccessibilityclient { };
>  
> -  kpmcore = callPackage ../development/libraries/kpmcore { };

There's already `// kdeGear` on top, so I guess `libsForQt5.kpmcore` works fine?
