From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xdg-desktop-portal: Update 1.20.0 breaks screensharing
Date: Mon, 17 Mar 2025 12:46:14 +0000
Message-ID: <390558.c2729367287@nixpkgs.nixlore.dev>
In-Reply-To: <390558@nixpkgs.nixlore.dev>
References: <390558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390558#issuecomment-2729367287
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wait, is the GNOME portal _supposed_ to work on Niri? I would not generally expect it to.

YaLTeR has worked a lot with GNOME in the past, and is familiar with its internals. Some GNOME-internal interfaces are implemented in niri, such that xdp-gnome can be reused rather than writing a desktop portal from scratch.
