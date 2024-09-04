From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_prometheus:_2.53.1_=E2=86=92_2.54.1?=
Date: Wed, 04 Sep 2024 07:22:54 +0000
Message-ID: <339345.r2279208333@nixpkgs.nixlore.dev>
In-Reply-To: <339345@nixpkgs.nixlore.dev>
References: <339345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339345#pullrequestreview-2279208333
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Prometheus has no longterm stable release so we generally backport all new versions. The new Remote Writes v2 seems to be backwards compatible, so I see no reason to not backport this as is.

Reviewed-by: fpletz <fpletz@users.noreply.github.com>
