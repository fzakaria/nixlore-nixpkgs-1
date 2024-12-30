From: "matdibu" <matdibu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rasdaemon: 0.8.0 -> 0.8.2
Date: Mon, 30 Dec 2024 13:38:29 +0000
Message-ID: <369375.c2565497466@nixpkgs.nixlore.dev>
In-Reply-To: <369375@nixpkgs.nixlore.dev>
References: <369375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369375#issuecomment-2565497466
X-GitHub-Login: matdibu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`0.8.1` passes `nix-build -A rasdaemon.passthru.tests`
but `0.8.2` fails with
```
machine # DBD::SQLite::db prepare failed: no such table: mc_event at /run/current-system/sw/bin/ras-mc-ctl line 1751.
machine # ras-mc-ctl: Error: mc_event table missing from /var/lib/rasdaemon/ras-mc_event.db. Run 'rasdaemon --record'.
```

I found these possibly similar issues
https://aur.archlinux.org/packages/rasdaemon?O=10&PP=10#comment-760344
https://forums.gentoo.org/viewtopic-t-1083862-start-0.html
https://github.com/mchehab/rasdaemon/issues/30
https://github.com/mchehab/rasdaemon/issues/53
https://github.com/mchehab/rasdaemon/issues/54
