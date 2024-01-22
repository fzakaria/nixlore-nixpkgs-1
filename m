From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "desktopToDarwinBundle: use imagemagick_light"
Date: Mon, 22 Jan 2024 02:53:50 +0000
Message-ID: <282764.c1903008464@nixpkgs.nixlore.dev>
In-Reply-To: <282764@nixpkgs.nixlore.dev>
References: <282764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282764#issuecomment-1903008464
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the error I get when building Inkscape.

```
desktopToDarwinBundle: Application bundles do not understand desktop entry field codes. Changed 'inkscape %F' to 'inkscape'.
desktopToDarwinBundle: using fixed icon /nix/store/mx068xiynld3qdknqgzpi1yjcfaq8rvc-inkscape-1.3.2/share/icons/hicolor/16x16/apps/org.inkscape.Inkscape.png for size 16
convert: no decode delegate for this image format `PNG' @ error/constitute.c/ReadImage/746.
convert: no images defined `/private/tmp/nix-build-inkscape-1.3.2.drv-0/tmp.abR6tIyZhK/16x16.png' @ error/convert.c/ConvertImageCommand/3362.
```
