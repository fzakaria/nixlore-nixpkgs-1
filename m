From: "linuxmobile" <linuxmobile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Whitesur-icon-theme
Date: Mon, 10 Feb 2025 19:59:07 +0000
Message-ID: <380279.c2649103214@nixpkgs.nixlore.dev>
In-Reply-To: <380279@nixpkgs.nixlore.dev>
References: <380279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380279#issuecomment-2649103214
X-GitHub-Login: linuxmobile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That was the test of the latest release, by the way. (notice the `....-Whitesur-icon-theme-2025-02-10/share/...`)

How did you try?  I just updated the package to version 2025-02-10 and it seems that there are no problems.

```nu
Running phase: dropIconThemeCache
Running phase: fixupPhase
Symlinking parent icon themes...
  theme: WhiteSur-dark
    parent: hicolor     -> /nix/store/yp2hvdjkz9xky0nf9lq4dydsfcavas9i-hicolor-icon-theme-0.18/share/icons/hicolor
    parent: breeze      ->
  theme: WhiteSur-light
    parent: hicolor     -> /nix/store/yp2hvdjkz9xky0nf9lq4dydsfcavas9i-hicolor-icon-theme-0.18/share/icons/hicolor
    parent: breeze      ->
  theme: WhiteSur
    parent: hicolor     -> /nix/store/yp2hvdjkz9xky0nf9lq4dydsfcavas9i-hicolor-icon-theme-0.18/share/icons/hicolor
    parent: breeze      ->
checking for references to /build/ in /nix/store/dx76x0z9mcjyr8b2812vcvazyybv7jb8-Whitesur-icon-theme-v2025-02-10...
patching script interpreter paths in /nix/store/dx76x0z9mcjyr8b2812vcvazyybv7jb8-Whitesur-icon-theme-v2025-02-10
fixupPhase completed in 2 minutes 43 seconds
/nix/store/dx76x0z9mcjyr8b2812vcvazyybv7jb8-Whitesur-icon-theme-v2025-02-10
```
