From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ydotool: refactor ; nixos/ydotool: init module & nixosTest
Date: Mon, 15 Apr 2024 21:15:07 +0000
Message-ID: <303745.c2057822042@nixpkgs.nixlore.dev>
In-Reply-To: <303745@nixpkgs.nixlore.dev>
References: <303745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303745#issuecomment-2057822042
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I really don't feel qualified to judge the correctness of all those service settings however…

TBH I just slapped every hardening option that `systemd-analyze security` suggested on there and checked if ydotool still works. A lot of `nixos-rebuild test` and reading the `systemd.exec` manpage.
