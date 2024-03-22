From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] _86Box: bring roms together
Date: Fri, 22 Mar 2024 19:36:50 +0000
Message-ID: <288072.rc1536103000@nixpkgs.nixlore.dev>
In-Reply-To: <288072.rc1535172742@nixpkgs.nixlore.dev>
References: <288072@nixpkgs.nixlore.dev> <288072.rc1535172742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288072#discussion_r1536103000
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2620,6 +2620,11 @@ with pkgs;
>  
>    _86Box = callPackage ../applications/emulators/86box { };
>  
> +  _86Box-with-roms = callPackage ../applications/emulators/86box {

OK
