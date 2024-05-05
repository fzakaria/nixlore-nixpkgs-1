From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] electron_29: 29.3.0 -> 29.3.2; electron_30: init at 30.0.2
Date: Sun, 05 May 2024 16:12:57 +0000
Message-ID: <309041.c2094864449@nixpkgs.nixlore.dev>
In-Reply-To: <309041@nixpkgs.nixlore.dev>
References: <309041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309041#issuecomment-2094864449
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilylange It seems that you're right. Some applications like vesktop work on sway with electron 30 with options (`--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime`), others like drawio, freetube with `--enable-features=UseOzonePlatform --ozone-platform=wayland` don't work
