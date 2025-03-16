From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maple-mono: 6.4 -> 7.0
Date: Sun, 16 Mar 2025 18:05:56 +0000
Message-ID: <390400.rc1997674514@nixpkgs.nixlore.dev>
In-Reply-To: <390400.patch.c7fc4ae81b36@nixpkgs.nixlore.dev>
References: <390400@nixpkgs.nixlore.dev> <390400.patch.c7fc4ae81b36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390400#discussion_r1997674514
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2429,12 +2429,52 @@ with pkgs;
>  
>    maliit-keyboard = libsForQt5.callPackage ../applications/misc/maliit-keyboard { };
>  
> -  maple-mono = (callPackage ../data/fonts/maple-font { }).Mono;

Some packages are being removed but no errors are being thrown for them.
