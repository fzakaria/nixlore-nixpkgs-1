From: "MatthewCash" <MatthewCash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing KDE Plasma 6 breaks existing GNOME installation
Date: Sun, 11 Aug 2024 21:51:04 +0000
Message-ID: <333747.c2282900774@nixpkgs.nixlore.dev>
In-Reply-To: <333747@nixpkgs.nixlore.dev>
References: <333747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333747#issuecomment-2282900774
X-GitHub-Login: MatthewCash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There appears to be https://docs.gtk.org/gtk4/running.html#gtk_theme, but it seems that the icon theme spec doesn't allow for overriding where the icon theme is located.

I was hoping for one that could be used to override the entire GTK config dir, something like the old `GTK2_RC_FILES` variable, but I don't think one exists for GTK 3 :/
