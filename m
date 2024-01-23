From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tutanota-desktop: 3.119.3 -> 3.122.5, use appimage
Date: Tue, 23 Jan 2024 14:43:44 +0000
Message-ID: <278953.rc1463387890@nixpkgs.nixlore.dev>
In-Reply-To: <278953.rc1443181251@nixpkgs.nixlore.dev>
References: <278953@nixpkgs.nixlore.dev> <278953.rc1443181251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278953#discussion_r1463387890
X-GitHub-Login: WolfangAukang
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

Got it, that makes sense. Updated.
