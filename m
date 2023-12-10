From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tftui: init at v0.9
Date: Sun, 10 Dec 2023 21:00:13 +0000
Message-ID: <272013.rc1421815594@nixpkgs.nixlore.dev>
In-Reply-To: <272013.rc1414490137@nixpkgs.nixlore.dev>
References: <272013@nixpkgs.nixlore.dev> <272013.rc1414490137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272013#discussion_r1421815594
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -42155,4 +42155,6 @@ with pkgs;
>    insulator2 = callPackage ../applications/misc/insulator2 {};
>  
>    animdl = python3Packages.callPackage ../applications/video/animdl { };
> +
> +  tftui = callPackage ../by-name/tf/tftui/package.nix { };

He's suggesting this to be removed because it's not needed when using the `by-name` hierarchy.
