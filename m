From: "BashBandito" <BashBandito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: proton-pass minimize and close argument no longer working
Date: Tue, 24 Dec 2024 23:49:00 +0000
Message-ID: <368026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368026
X-GitHub-Login: BashBandito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

When using home-manager for xdg autostart to have proton-pass launch at startup, I had --minimize set as an argument previously, and it would start the application minimized on OS boot, which is ideal. In one of the recent updates, this no longer works. When proton-pass launches on startup, it launches in the foreground, and I can't find any other way to force it to minimize.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Setup XDG autostart via home-manager for proton pass
2. Set the exec line with --minimize or even --close argument.
3. Reboot

## Expected behavior

I expect to be able to use an argument in the exec line for xdg autostart entry that can force the app to minimize on startup.

## Additional context

The argument used to work, but no longer works in recent updates.

## Notify maintainers

@luftmensch-luftmensch 
@massix 
@SebTM

---
GitHub: https://github.com/NixOS/nixpkgs/issues/368026
