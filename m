From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgnome-games-support: support cross compilation
Date: Tue, 14 Nov 2023 21:38:51 +0000
Message-ID: <267373.c1811365481@nixpkgs.nixlore.dev>
In-Reply-To: <267373@nixpkgs.nixlore.dev>
References: <267373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267373#issuecomment-1811365481
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
libgnome-games-support-aarch64-unknown-linux-gnu> valac -C --pkg gtk+-3.0 --target-glib ' 2.40.0' --pkg glib-2.0 --pkg gio-2.0 --pkg gee-0.8 --color=always --directory games/libgnome-games-support-1.so.3.0.4.p --basedir ../games --library gnome-games-support-1 --header games/libgnome-games-support.h --vapi ../libgnome-games-support-1.vapi --abi-stability --target-glib=2.44 ../games/config.vapi ../games/gridframe.vala ../games/scores/category.vala ../games/scores/context.vala ../games/scores/dialog.vala ../games/scores/directory-importer.vala ../games/scores/history-file-importer.vala ../games/scores/importer.vala ../games/scores/score.vala
libgnome-games-support-aarch64-unknown-linux-gnu> error: Package `gee-0.8' not found in specified Vala API directories or GObject-Introspection GIR directories
```

weird that it only fails when cross-compiling
