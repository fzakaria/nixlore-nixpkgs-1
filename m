From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sfwbar 1.0_beta13 -> 1.0_beta14
Date: Wed, 12 Jun 2024 13:40:29 +0000
Message-ID: <319293.rc1636486667@nixpkgs.nixlore.dev>
In-Reply-To: <319293.patch.3532ff0eaee8@nixpkgs.nixlore.dev>
References: <319293@nixpkgs.nixlore.dev> <319293.patch.3532ff0eaee8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319293#discussion_r1636486667
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sf/sfwbar/package.nix b/pkgs/by-name/sf/sfwbar/package.nix
> @@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
>      owner = "LBCrion";
>      repo = pname;

this should be a string

replace with the name of the repo
