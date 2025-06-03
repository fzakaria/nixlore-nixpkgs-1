From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] packet: init at 0.3.4
Date: Tue, 03 Jun 2025 12:29:17 +0000
Message-ID: <413357.c2935009025@nixpkgs.nixlore.dev>
In-Reply-To: <413357@nixpkgs.nixlore.dev>
References: <413357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413357#issuecomment-2935009025
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I read the source code and it appears to be using [`gio.NetworkMonitor`](https://docs.gtk.org/gio/iface.NetworkMonitor.html) which is built into GTK, so I really wonder what could be wrong here
