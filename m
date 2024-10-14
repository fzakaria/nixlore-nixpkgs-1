From: "km-clay" <km-clay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cy: init at 1.0.0
Date: Mon, 14 Oct 2024 22:56:57 +0000
Message-ID: <348639.rc1800209595@nixpkgs.nixlore.dev>
In-Reply-To: <348639.rc1800206877@nixpkgs.nixlore.dev>
References: <348639@nixpkgs.nixlore.dev> <348639.rc1800206877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348639#discussion_r1800209595
X-GitHub-Login: km-clay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -522,6 +522,8 @@ with pkgs;
>  
>    crow-translate = libsForQt5.callPackage ../applications/misc/crow-translate { };
>  
> +  cy = callPackage ../tools/misc/cy { };

that was where I originally had it, forgot to change it in all-packages once i moved it to by-name, should be fixed now
