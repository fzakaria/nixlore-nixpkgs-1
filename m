From: "qubitnano" <qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zelda64recomp: init at 1.2.2
Date: Tue, 24 Jun 2025 21:24:55 +0000
Message-ID: <313013.c3001922863@nixpkgs.nixlore.dev>
In-Reply-To: <313013@nixpkgs.nixlore.dev>
References: <313013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313013#issuecomment-3001922863
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The last push I removed the flag to force X11 since it used to exit months ago. RT64 added wayland support a while back. Looks like there's still some issues with wayland. Loaded okay for me with KDE and wayland without mods. Perhaps something to do with mods? Anyway, it defaults to X11 again, with an added option to build with wayland if wanted.
