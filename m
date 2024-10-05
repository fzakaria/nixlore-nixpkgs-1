From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] {staruml, figma-linux, infracost, obsidian, scaleway-cli, netbeans}: migrate to by-name
Date: Sat, 05 Oct 2024 04:23:31 +0000
Message-ID: <332171.rc1788506724@nixpkgs.nixlore.dev>
In-Reply-To: <332171.patch.3f286091233c@nixpkgs.nixlore.dev>
References: <332171@nixpkgs.nixlore.dev> <332171.patch.3f286091233c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332171#discussion_r1788506724
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netbeans/package.nix b/pkgs/by-name/ne/netbeans/package.nix
> @@ -1,5 +1,5 @@
>  { lib, stdenv, fetchurl, makeWrapper, makeDesktopItem, which, unzip, libicns, imagemagick
> -, jdk, perl
> +, jdk17, perl

We might be able to bump this to jdk21. [Per the download page](https://netbeans.apache.org/front/main/download/nb21/index.html):

> The Apache NetBeans 21 binary releases require JDK 11+, and officially support running on JDK 11, 17 and 21.
