From: "PetarKirov" <PetarKirov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions: auto-update
Date: Sat, 13 Jan 2024 22:54:25 +0000
Message-ID: <280830.c1890787867@nixpkgs.nixlore.dev>
In-Reply-To: <280830@nixpkgs.nixlore.dev>
References: <280830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280830#issuecomment-1890787867
X-GitHub-Login: PetarKirov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got the following error locally:
```
gtk4-ding_at_smedius.gitlab.com.patch> building '/nix/store/hdamyxbc1m2sraihk4xbwxx0kzfirrfa-gtk4-ding_at_smedius.gitlab.com.patch.drv'
gnome-shell-extension-gtk4-desktop-icons-ng-ding> building '/nix/store/c4gfxgjh8hgjxc297h1irvpb2wyqj2kw-gnome-shell-extension-gtk4-desktop-icons-ng-ding-70.drv'
gnome-shell-extension-gtk4-desktop-icons-ng-ding> Running phase: unpackPhase
gnome-shell-extension-gtk4-desktop-icons-ng-ding> unpacking source archive /nix/store/hzfpbl9jfckg2q3pkz0xyfspr0j78dqx-source
gnome-shell-extension-gtk4-desktop-icons-ng-ding> source root is source
gnome-shell-extension-gtk4-desktop-icons-ng-ding> Running phase: patchPhase
gnome-shell-extension-gtk4-desktop-icons-ng-ding> applying patch /nix/store/33vlfajgg3p9p3nq7wkv89bs1islgb63-gtk4-ding_at_smedius.gitlab.com.patch
gnome-shell-extension-gtk4-desktop-icons-ng-ding> patching file app/fileItemMenu.js
gnome-shell-extension-gtk4-desktop-icons-ng-ding> Hunk #1 FAILED at 683.
gnome-shell-extension-gtk4-desktop-icons-ng-ding> 1 out of 1 hunk FAILED -- saving rejects to file app/fileItemMenu.js.rej
gnome-shell-extension-gtk4-desktop-icons-ng-ding> patching file app/preferences.js
gnome-shell-extension-gtk4-desktop-icons-ng-ding> Hunk #1 succeeded at 29 with fuzz 1 (offset -2 lines).
gnome-shell-extension-gtk4-desktop-icons-ng-ding> Hunk #2 succeeded at 37 with fuzz 1 (offset -2 lines).
gnome-shell-extension-gtk4-desktop-icons-ng-ding> Hunk #3 succeeded at 49 with fuzz 1 (offset 1 line).
gnome-shell-extension-gtk4-desktop-icons-ng-ding> patching file dingManager.js
gnome-shell-extension-gtk4-desktop-icons-ng-ding> Hunk #1 succeeded at 401 (offset 4 lines).
gnome-shell-extension-gtk4-desktop-icons-ng-ding> Hunk #2 succeeded at 425 with fuzz 2 (offset 4 lines).
error: builder for '/nix/store/c4gfxgjh8hgjxc297h1irvpb2wyqj2kw-gnome-shell-extension-gtk4-desktop-icons-ng-ding-70.drv' failed with exit code 1;
       last 10 log lines:
       > patching file app/fileItemMenu.js
       > Hunk #1 FAILED at 683.
       > 1 out of 1 hunk FAILED -- saving rejects to file app/fileItemMenu.js.rej
       > patching file app/preferences.js
       > Hunk #1 succeeded at 29 with fuzz 1 (offset -2 lines).
       > Hunk #2 succeeded at 37 with fuzz 1 (offset -2 lines).
       > Hunk #3 succeeded at 49 with fuzz 1 (offset 1 line).
       > patching file dingManager.js
       > Hunk #1 succeeded at 401 (offset 4 lines).
       > Hunk #2 succeeded at 425 with fuzz 2 (offset 4 lines).
       For full logs, run 'nix log /nix/store/c4gfxgjh8hgjxc297h1irvpb2wyqj2kw-gnome-shell-extension-gtk4-desktop-icons-ng-ding-70.drv'.
```

I'll see if I can fix it...
