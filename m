From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nv-codec-headers: 12.0.16.0 -> 12.1.14.0, ffmpeg: 6.0 -> 6.1, jellyfin-ffmpeg: 6.0-7 -> 6.0.1-1
Date: Mon, 04 Dec 2023 10:25:00 +0000
Message-ID: <271905.rc1413659583@nixpkgs.nixlore.dev>
In-Reply-To: <271905.patch.10ea6439961e@nixpkgs.nixlore.dev>
References: <271905@nixpkgs.nixlore.dev> <271905.patch.10ea6439961e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271905#discussion_r1413659583
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mpd/default.nix b/pkgs/servers/mpd/default.nix
> @@ -148,6 +148,15 @@ let
>  
>        depsBuildBuild = [ buildPackages.stdenv.cc ];
>  
> +      # FIXME: see if it stills necessary and remove on next release

```suggestion
      # FIXME: see if it's still necessary and remove on next release
```
