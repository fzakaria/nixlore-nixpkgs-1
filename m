From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/8]_speakersafetyd:_1.0.2_=E2=86=92_1.1.2;_refactor?= =?utf-8?q?_package;_add_myself_as_maintainer?=
Date: Sun, 29 Jun 2025 13:40:07 +0000
Message-ID: <420070.c3016708814@nixpkgs.nixlore.dev>
In-Reply-To: <420070@nixpkgs.nixlore.dev>
References: <420070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420070#issuecomment-3016708814
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue was the `User=` line in the `speakersafetyd.service` unit file shipped in the output, which got introduced.

I'll send a re-apply of this PR, including the fix.
