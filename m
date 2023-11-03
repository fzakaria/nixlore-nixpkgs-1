From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] factor-lang: 0.98 -> 0.99
Date: Fri, 03 Nov 2023 13:05:50 +0000
Message-ID: <264231.rc1381655216@nixpkgs.nixlore.dev>
In-Reply-To: <264231.patch.85d04f272abf@nixpkgs.nixlore.dev>
References: <264231@nixpkgs.nixlore.dev> <264231.patch.85d04f272abf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264231#discussion_r1381655216
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/factor-lang/factor99.nix b/pkgs/development/compilers/factor-lang/factor99.nix
> @@ -219,6 +214,5 @@ stdenv.mkDerivation {
>      license = licenses.bsd2;
>      maintainers = with maintainers; [ vrthra spacefrogg ];
>      platforms = lib.intersectLists platforms.x86_64 platforms.linux;
> -    mainProgram = "factor";

"factor" is still the main program.
