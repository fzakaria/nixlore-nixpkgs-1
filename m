From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xephem: init at 4.2.0
Date: Sun, 10 Mar 2024 11:48:58 +0000
Message-ID: <294622.rc1518830236@nixpkgs.nixlore.dev>
In-Reply-To: <294622@nixpkgs.nixlore.dev>
References: <294622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294622#discussion_r1518830236
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -39617,6 +39617,9 @@ with pkgs;
>    vite = libsForQt5.callPackage ../applications/science/misc/vite { };
>  
>    xearth = callPackage ../applications/science/astronomy/xearth { };
> +
> +  xephem = callPackage ../applications/science/astronomy/xephem { };

Consider moving `pkgs/applications/science/astronomy/xephem/default.nix` to `pkgs/by-name/xe/xephem/package.nix`, so you don't need this line in all-packages.nix.
