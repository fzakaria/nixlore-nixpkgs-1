From: "amesgen" <amesgen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_radicle-node:_1.0.0-rc.9_=E2=86=92_1.0.0-rc.10,?= =?utf-8?q?_wrappers_and_a_better_package_test?=
Date: Tue, 04 Jun 2024 20:26:48 +0000
Message-ID: <313740.r2097326659@nixpkgs.nixlore.dev>
In-Reply-To: <313740@nixpkgs.nixlore.dev>
References: <313740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313740#pullrequestreview-2097326659
X-GitHub-Login: amesgen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

FTR: When I built this locally, I got a test failure:
```
thread 'tests::e2e::test_connection_crossing' panicked at radicle-node/src/tests/e2e.rs:859:9:
assertion `left == right` failed
  left: Outbound
 right: Inbound
```
It went away after re-running though.

Reviewed-by: amesgen <amesgen@users.noreply.github.com>
