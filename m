From: "nvmd" <nvmd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodi-upnext: init at 1.1.9+matrix1
Date: Sat, 15 Jun 2024 08:40:26 +0000
Message-ID: <319239.rc1640911812@nixpkgs.nixlore.dev>
In-Reply-To: <319239.rc1639425561@nixpkgs.nixlore.dev>
References: <319239@nixpkgs.nixlore.dev> <319239.rc1639425561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319239#discussion_r1640911812
X-GitHub-Login: nvmd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi/addons/upnext/default.nix b/pkgs/applications/video/kodi/addons/upnext/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +buildKodiAddon rec {
> +  pname = "upnext";
> +  namespace = "service.upnext";
> +  version = "1.1.9+matrix.1";
> +
> +  src = fetchzip {
> +    url = "https://mirrors.kodi.tv/addons/${lib.toLower rel}/${namespace}/${namespace}-${version}.zip";

> FYI, the kodi addons blobs found in the repository are the one submitted to the github repos you can find here: https://kodi.wiki/view/Official_add-on_repository
> 
> So the "problem" here to me is that the addon developers didn't submit the needed PRs to kodi, not the other way around.

Thanks for the link!
That's interesting. They're just copying the addon files to their own repo...
