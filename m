From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeciv: 3.1.4 -> 3.1.5
Date: Thu, 15 May 2025 14:33:38 +0000
Message-ID: <406820.r2843960055@nixpkgs.nixlore.dev>
In-Reply-To: <406820@nixpkgs.nixlore.dev>
References: <406820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406820#pullrequestreview-2843960055
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks, I built on x64 nixos and ran all builds of the game:

```
[nix-shell:~/.cache/nixpkgs-review/pr-406820]$ freeciv-qt
3: Didn't find the option file. Creating a new one.
Warning: Ignoring XDG_SESSION_TYPE=wayland on Gnome. Use QT_QPA_PLATFORM=wayland to run on Wayland anyway.
1: Failed to setup font for role gui_qt_font_city_productions.
1: Failed to setup font for role gui_qt_font_reqtree_text.

[nix-shell:~/.cache/nixpkgs-review/pr-406820]$ freeciv-sdl2
3: Migrating options from sdl to sdl2 client
3: Using Video Output: x11

[nix-shell:~/.cache/nixpkgs-review/pr-406820]$ freeciv-gtk3.22 
3: Migrating options from gtk2 to gtk3 client
3: Migrating options from gtk3 to gtk3.22 client
```

seems to run and play just fine.

Reviewed-by: JohnAZoidberg <JohnAZoidberg@users.noreply.github.com>
