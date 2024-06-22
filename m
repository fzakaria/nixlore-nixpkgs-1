From: "mjoerg" <mjoerg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotify: 1.2.17.834.g26ee1129 -> 1.2.38.720.ga4a70a0e
Date: Sat, 22 Jun 2024 08:58:17 +0000
Message-ID: <321077.rc1649614683@nixpkgs.nixlore.dev>
In-Reply-To: <321077.patch.2309b354bf78@nixpkgs.nixlore.dev>
References: <321077@nixpkgs.nixlore.dev> <321077.patch.2309b354bf78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321077#discussion_r1649614683
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/spotify/darwin.nix b/pkgs/applications/audio/spotify/darwin.nix
> @@ -9,17 +9,17 @@
> [...]
> +      sha256 = "sha256-jQt5lmquxHU6jw1vtEoTsbwryv/6XBZQ2IT7KobKYvk=";
>      })
>    else (
>      fetchurl {
> -      url = "https://web.archive.org/web/20230808124637/https://download.scdn.co/Spotify.dmg";
> -      sha256 = "sha256-aaYMbZpa2LvyBeXmEAjrRYfYqbudhJHR/hvCNTsNQmw=";
> +      url = "https://web.archive.org/web/20240601115919/https://download.scdn.co/Spotify.dmg";
> +      sha256 = "sha256-1IVIZpwlwlIjl/UeSyYOQOrQk7sMxrHCQsCkcVMqcfo=";

```suggestion
      url = "https://web.archive.org/web/20240622065548/https://download.scdn.co/Spotify.dmg";
      hash = "sha256-hvS0xnmJQoQfNJRFsLBQk8AJjDOzDy+OGwNOq5Ms/O0=";
```
