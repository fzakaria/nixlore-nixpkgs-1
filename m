From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_gupnp-igd:_1.2.0_=E2=86=92_1.6.0;_gupnp-igd:_re?= =?utf-8?q?factor;_libnice:_refactor_and_switch_to_gupnp-igd=5F1=5F6?=
Date: Sun, 13 Apr 2025 15:49:55 +0000
Message-ID: <395063.c2800005483@nixpkgs.nixlore.dev>
In-Reply-To: <395063@nixpkgs.nixlore.dev>
References: <395063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395063#issuecomment-2800005483
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The first (unreasonable) approach is to branch out from staging and group all the libsoup related updates on a branch

This sounds nicest to me? It lets things be reviewed separately and avoids the need to merge loads of PRs all at the same time.
