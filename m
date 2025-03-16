From: "oluceps" <oluceps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maple-mono: 6.4 -> 7.0
Date: Sun, 16 Mar 2025 18:52:01 +0000
Message-ID: <390400.rc1997682418@nixpkgs.nixlore.dev>
In-Reply-To: <390400.rc1997674514@nixpkgs.nixlore.dev>
References: <390400@nixpkgs.nixlore.dev> <390400.rc1997674514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390400#discussion_r1997682418
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2429,12 +2429,52 @@ with pkgs;
>  
>    maliit-keyboard = libsForQt5.callPackage ../applications/misc/maliit-keyboard { };
>  
> -  maple-mono = (callPackage ../data/fonts/maple-font { }).Mono;

> Some packages are being removed but no errors are being thrown for them.

This has not been removed, see the change in L2432.
Former `.Mono` is the default TrueType with ligature, which is represented by `.truetype` in the output attrs now.
