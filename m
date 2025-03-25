From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_47_=E2=86=92_48?=
Date: Tue, 25 Mar 2025 05:11:16 +0000
Message-ID: <386514.c2750099994@nixpkgs.nixlore.dev>
In-Reply-To: <386514@nixpkgs.nixlore.dev>
References: <386514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386514#issuecomment-2750099994
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wanted to get the `localsearch` update fast due to a few upstream issues I encounter. Since it doesn't trigger to many rebuilds, I opened:

- https://github.com/NixOS/nixpkgs/pull/392967

Which has the same diff as the `localsearch/` diff of this PR. I haven't built my system with that patch, so I have no guarantee it'll work with GNOME 47, but hopefully it will.
