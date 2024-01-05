From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tutanota-desktop: 3.119.3 -> 3.122.5, use appimage
Date: Fri, 05 Jan 2024 20:34:53 +0000
Message-ID: <278953.rc1443346643@nixpkgs.nixlore.dev>
In-Reply-To: <278953.rc1443181251@nixpkgs.nixlore.dev>
References: <278953@nixpkgs.nixlore.dev> <278953.rc1443181251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278953#discussion_r1443346643
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/tutanota-desktop/default.nix b/pkgs/applications/networking/mailreaders/tutanota-desktop/default.nix
> @@ -1,61 +1,43 @@
> [...]
> -  desktopItems = makeDesktopItem {
> -    name = pname;
> -    exec = "tutanota-desktop";
> -    icon = "tutanota-desktop";
> -    comment = meta.description;
> -    desktopName = "Tutanota Desktop";
> -    genericName = "Email Reader";
> +  appimageContents = appimageTools.extractType2 {

Documentation was updated recently, before that most maintainers just copied from each other outdated method. https://github.com/NixOS/nixpkgs/pull/276029
