From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_libbacktrace:_unstable-2023-11-30_=E2=86=92_0-u?= =?utf-8?q?nstable-2024-03-02?=
Date: Sun, 03 Mar 2024 00:03:38 +0000
Message-ID: <292895.c1974947494@nixpkgs.nixlore.dev>
In-Reply-To: <292895@nixpkgs.nixlore.dev>
References: <292895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292895#issuecomment-1974947494
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if we want to rebuild upwards from libbacktrace in this cycle. The workaround is in place, so unless this fixes any regressions we should probably schedule it for the next cycle.
