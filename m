From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_[Backport_release-23.11]_alacritty:_0.12.3_?= =?utf-8?q?=E2=86=92_0.13.2?=
Date: Mon, 29 Apr 2024 07:47:51 +0000
Message-ID: <307554.c2082081933@nixpkgs.nixlore.dev>
In-Reply-To: <307554@nixpkgs.nixlore.dev>
References: <307554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307554#issuecomment-2082081933
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the work, but I feel like this defeats a bit the point of the stable NixOS release.
This backport will actually deprecated alacritty configuration options: https://github.com/alacritty/alacritty/releases/tag/v0.13.0
For those that want the latest and greatest, we have NixOS unstable.
We do backport some software that for example depends on external platforms or where it's impossible to separate security fixes from feature upgrades i.e. several electron applications.
