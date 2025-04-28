From: "jiriks74" <jiriks74@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: heroic: Installation settings popup is not scrollable
Date: Mon, 28 Apr 2025 12:51:59 +0000
Message-ID: <402282.c2835143819@nixpkgs.nixlore.dev>
In-Reply-To: <402282@nixpkgs.nixlore.dev>
References: <402282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402282#issuecomment-2835143819
X-GitHub-Login: jiriks74
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that it works with Electron 32. Electron versions 33 and 34 are broken.

Screenshot
![Image](https://github.com/user-attachments/assets/ad38139f-1f86-48f6-8be2-56cede10adc6)

`stderr` seems to be fine as well:

`stderr`
```
which: no wine in (/run/wrappers/bin:/usr/bin:/usr/sbin:/nix/store/r8xiqydgjbxixvqa092ag18zmnvlnbyc-kitty-0.41.1/bin:/nix/store/mzz2gjndjz6l5l2ciavj27dlibj5bpd6-imagemagick-7.1.1-47/bin:/nix/store/sd53azq9cmycvrz1x7c5wnmbb8isz8jg-ncurses-6.5-dev/bin:/run/wrappers/bin:/home/jirka/.local/share/flatpak/exports/bin:/var/lib/flatpak/exports/bin:/home/jirka/.nix-profile/bin:/nix/profile/bin:/home/jirka/.local/state/nix/profile/bin:/etc/profiles/per-user/jirka/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin)
APPIMAGE env is not defined, current application is not an AppImage
(14:55:46) WARNING: [Backend]:          Failed to register protocol with OS.
which: no wine in (/run/wrappers/bin:/usr/bin:/usr/sbin:/nix/store/r8xiqydgjbxixvqa092ag18zmnvlnbyc-kitty-0.41.1/bin:/nix/store/mzz2gjndjz6l5l2ciavj27dlibj5bpd6-imagemagick-7.1.1-47/bin:/nix/store/sd53azq9cmycvrz1x7c5wnmbb8isz8jg-ncurses-6.5-dev/bin:/run/wrappers/bin:/home/jirka/.local/share/flatpak/exports/bin:/var/lib/flatpak/exports/bin:/home/jirka/.nix-profile/bin:/nix/profile/bin:/home/jirka/.local/state/nix/profile/bin:/etc/profiles/per-user/jirka/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin)
(14:55:46) WARNING: [Backend]:          refresh not implemented on Sideload Library Manager
(14:55:47) WARNING: [Backend]:          listUpdateableGames not implemented on Sideload Library Manager
which: no wine in (/run/wrappers/bin:/usr/bin:/usr/sbin:/nix/store/r8xiqydgjbxixvqa092ag18zmnvlnbyc-kitty-0.41.1/bin:/nix/store/mzz2gjndjz6l5l2ciavj27dlibj5bpd6-imagemagick-7.1.1-47/bin:/nix/store/sd53azq9cmycvrz1x7c5wnmbb8isz8jg-ncurses-6.5-dev/bin:/run/wrappers/bin:/home/jirka/.local/share/flatpak/exports/bin:/var/lib/flatpak/exports/bin:/home/jirka/.nix-profile/bin:/nix/profile/bin:/home/jirka/.local/state/nix/profile/bin:/etc/profiles/per-user/jirka/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin)
```
