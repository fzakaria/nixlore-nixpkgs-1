From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] greetd.qtgreet: init at 2.0.3.95
Date: Tue, 22 Apr 2025 01:54:01 +0000
Message-ID: <400619.rc2053194184@nixpkgs.nixlore.dev>
In-Reply-To: <400619.patch.5e6f63e9f875@nixpkgs.nixlore.dev>
References: <400619@nixpkgs.nixlore.dev> <400619.patch.5e6f63e9f875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400619#discussion_r2053194184
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wayqt/default.nix b/pkgs/development/libraries/wayqt/default.nix
> @@ -5,48 +5,41 @@
> [...]
>      pkg-config
> -    qttools
>      ninja
>    ];
>  
>    buildInputs = [
> -    qtbase
> -    qtwayland

wayqt is defined in `pkgs/top-level/qt6-packages.nix`. The previous writing is correct unless you move it to `
by-name`
