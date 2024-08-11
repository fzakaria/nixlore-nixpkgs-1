From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing KDE Plasma 6 breaks existing GNOME installation
Date: Sun, 11 Aug 2024 21:48:23 +0000
Message-ID: <333747.c2282900134@nixpkgs.nixlore.dev>
In-Reply-To: <333747@nixpkgs.nixlore.dev>
References: <333747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333747#issuecomment-2282900134
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder if there is some type of GTK_HOME variable that could be set so that the Plasma session can have its own GTK config location.

There appears to be https://docs.gtk.org/gtk4/running.html#gtk_theme, but it seems that the icon theme spec doesn't allow for overriding where the icon theme is located.
