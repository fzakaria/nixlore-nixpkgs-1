From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki: 25.02.5 -> 25.07.5
Date: Tue, 19 Aug 2025 12:23:39 +0000
Message-ID: <425219.r3132087973@nixpkgs.nixlore.dev>
In-Reply-To: <425219@nixpkgs.nixlore.dev>
References: <425219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425219#pullrequestreview-3132087973
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to build `anki` fine on `x86_64-linux`, but when starting it, I get:
```
[nix-shell:~/.cache/nixpkgs-review/pr-425219]$ ./results/anki-x86_64-linux/bin/anki
Starting Anki 25.07.5...
Qt warning: Failed to create wl_display (No such file or directory)
Qt info: Could not load the Qt platform plugin "wayland" in "" even though it was found.
Qt fatal: This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: wayland, wayland-egl, minimalegl, xcb, eglfs, linuxfb, vkkhrdisplay, vnc, minimal, offscreen.

Aborted                    (core dumped) ./results/anki-x86_64-linux/bin/anki
