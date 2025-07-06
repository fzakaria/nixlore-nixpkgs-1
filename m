From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: peazip: Gnome can't find the package's icon and name
Date: Sun, 06 Jul 2025 09:07:21 +0000
Message-ID: <421876.c3041229777@nixpkgs.nixlore.dev>
In-Reply-To: <421876@nixpkgs.nixlore.dev>
References: <421876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421876#issuecomment-3041229777
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to reproduce this behavior on my GNOME 48.1 and Wayland.

The Alt+Tab switcher only displays the icon and name when peazip is launched with `QT_QPA_PLATFORM=xcb peazip`.
