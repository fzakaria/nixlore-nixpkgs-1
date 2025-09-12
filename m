From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazaar: init at 0.5.10
Date: Fri, 12 Sep 2025 14:34:35 +0000
Message-ID: <415884.c3285540894@nixpkgs.nixlore.dev>
In-Reply-To: <415884@nixpkgs.nixlore.dev>
References: <415884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415884#issuecomment-3285540894
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup, just as I thought, everything working as intended on GNOME right now (but not KDE Plasma with just `services.gvfs.enable = true;`):

https://github.com/user-attachments/assets/6f1fb7bb-d285-4941-9f49-81e532a418ac

I'll need to look further what is needed for bazaar to load the Flathub layout on desktop environments other than GNOME (or even just a plain Wayland compositor like sway)...

This all probably warrants a NixOS module, for example also to automatically run `bazaar service`, what do you think?
