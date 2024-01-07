From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] GNOME updates 2024-01-07
Date: Sun, 07 Jan 2024 09:43:43 +0000
Message-ID: <279315.rc1443970689@nixpkgs.nixlore.dev>
In-Reply-To: <279315.rc1443970004@nixpkgs.nixlore.dev>
References: <279315@nixpkgs.nixlore.dev> <279315.rc1443970004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279315#discussion_r1443970689
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/misc/gitg/default.nix b/pkgs/desktops/gnome/misc/gitg/default.nix
> @@ -30,22 +31,13 @@
>  
>  stdenv.mkDerivation rec {

I honestly don't do backports by default unless I have reasons for that :shrug:
