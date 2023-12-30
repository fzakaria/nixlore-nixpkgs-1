From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quartus-prime-lite: 20.1.1.720 -> 22.1std.2.922
Date: Sat, 30 Dec 2023 14:49:25 +0000
Message-ID: <277610.r1799563941@nixpkgs.nixlore.dev>
In-Reply-To: <277610@nixpkgs.nixlore.dev>
References: <277610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277610#pullrequestreview-1799563941
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested:

* `quartus` builds and runs (GUI opens).
* `nix-build -A quartus-prime-lite.tests` pass (so `questa` should work).

NOTE: `vsim` now requires a license to run, but apparently one can run `vcom` and `vlog` without a license.
