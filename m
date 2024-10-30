From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] jellyseerr: 1.9.2 -> 2.0.1
Date: Wed, 30 Oct 2024 18:33:13 +0000
Message-ID: <350376.rc1823190708@nixpkgs.nixlore.dev>
In-Reply-To: <350376.r2405928953@nixpkgs.nixlore.dev>
References: <350376@nixpkgs.nixlore.dev> <350376.r2405928953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350376#discussion_r1823190708
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/jellyseerr/default.nix b/pkgs/servers/jellyseerr/default.nix
> @@ -85,12 +78,12 @@ mkYarnPackage rec {
> [...]
>        Jellyseerr is a free and open source software application for managing
> -      requests for your media library. It is a a fork of Overseerr built to
> +      requests for your media library. It is a fork of Overseerr built to
>        bring support for Jellyfin & Emby media servers!
>      '';
>      license = licenses.mit;
>      maintainers = with maintainers; [ camillemndn ];
>      platforms = platforms.linux;

```suggestion
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ camillemndn ];
    platforms = lib.platforms.linux;
```
(removing `with lib;`)
