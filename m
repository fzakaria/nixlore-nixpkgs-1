From: "Eddio0141" <Eddio0141@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xdg-desktop-portal-termfilechooser: init at 0.4.0
Date: Sun, 09 Feb 2025 19:37:30 +0000
Message-ID: <372528.c2646553849@nixpkgs.nixlore.dev>
In-Reply-To: <372528@nixpkgs.nixlore.dev>
References: <372528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372528#issuecomment-2646553849
X-GitHub-Login: Eddio0141
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very nice, I've tested this and it works perfectly
Also zenity isn't using the correct file picker for you because you should be using `GDK_DEBUG=portals` instead, but the readme seemed to have forgotten to update that example
It does mention this change at the bottom of the readme though

> Since [this merge request in GNOME](https://gitlab.gnome.org/GNOME/gtk/-/merge_requests/4829), GTK_USE_PORTAL=1 seems to be replaced with GDK_DEBUG=portals.
