From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: 9.7.0 -> 9.9.0
Date: Fri, 10 Nov 2023 14:24:42 +0000
Message-ID: <266494.rc1389468312@nixpkgs.nixlore.dev>
In-Reply-To: <266494.rc1389465103@nixpkgs.nixlore.dev>
References: <266494@nixpkgs.nixlore.dev> <266494.rc1389465103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266494#discussion_r1389468312
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libvirt/default.nix b/pkgs/development/libraries/libvirt/default.nix
> @@ -114,13 +114,13 @@ stdenv.mkDerivation rec {
>    # NOTE: You must also bump:
>    # <nixpkgs/pkgs/development/python-modules/libvirt/default.nix>
>    # SysVirt in <nixpkgs/pkgs/top-level/perl-packages.nix>

I think the comment is good to have, just the use of the word "must" is wrong.
