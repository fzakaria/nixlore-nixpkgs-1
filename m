From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bcachefs: unlock-bcachefs-*.service fails with `device = "UUID=..."`
Date: Fri, 07 Jun 2024 13:05:00 +0000
Message-ID: <317901.c2154797150@nixpkgs.nixlore.dev>
In-Reply-To: <317901@nixpkgs.nixlore.dev>
References: <317901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317901#issuecomment-2154797150
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A workaround here: https://github.com/NixOS/nixpkgs/pull/316695#issuecomment-2143984073

Apparently this is a systemd bug: https://github.com/NixOS/nixpkgs/pull/316695#issuecomment-2144630389 (Upstream issue: https://github.com/systemd/systemd/issues/28989)

CC: @lheckemann 

I feel like a lot of issues like https://github.com/NixOS/nixpkgs/issues/316396 these keep popping up due to slow moving systemd and incompatibility with our current mounting methods.
