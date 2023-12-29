From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodiPackages.mediacccde: init at 0.3.0
Date: Fri, 29 Dec 2023 22:23:49 +0000
Message-ID: <277344.rc1438431323@nixpkgs.nixlore.dev>
In-Reply-To: <277344.patch.85c38cd362cc@nixpkgs.nixlore.dev>
References: <277344@nixpkgs.nixlore.dev> <277344.patch.85c38cd362cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277344#discussion_r1438431323
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi/addons/mediacccde/default.nix b/pkgs/applications/video/kodi/addons/mediacccde/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +buildKodiAddon rec {
> +  pname = "media.ccc.de";
> +  namespace = "plugin.video.media-ccc-de";
> +  version = "0.3.0+matrix.1";
> +
> +  src = fetchzip {
> +    url = "https://mirrors.kodi.tv/addons/nexus/plugin.video.media-ccc-de/plugin.video.media-ccc-de-${version}.zip";
> +    sha256 = "sha256-T8J2HtPVDfaPU0gZEa0xVBzwjNInxkRFCCSxS53QhmU=";

```suggestion
    hash = "sha256-T8J2HtPVDfaPU0gZEa0xVBzwjNInxkRFCCSxS53QhmU=";
```
