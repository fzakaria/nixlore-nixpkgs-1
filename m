From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_nut_2.8.0_=E2=86=92_2.8.2?=
Date: Thu, 22 Aug 2024 19:11:27 +0000
Message-ID: <310868.c2305454844@nixpkgs.nixlore.dev>
In-Reply-To: <310868@nixpkgs.nixlore.dev>
References: <310868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310868#issuecomment-2305454844
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> NUT version 2.8.0 contains a critical bug: If the UPS autonomously switches to calibration mode, then NUT never updates its state once calibration is done. This means it will never take any action on loss of power, i.e. the UPS will run out its battery, likely damaging the hardware.

Should we backport https://github.com/NixOS/nixpkgs/pull/334807 ("nut: 2.8.0 -> 2.8.2") to NixOS 24.05?
