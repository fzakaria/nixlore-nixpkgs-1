From: "roastiek" <roastiek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_alsa-ucm-conf:_1.2.15.1_=E2=86=92_1.2.15.3-unst?= =?utf-8?q?able-2026-01-29;_validate_in_alsa-lib?=
Date: Tue, 29 Jul 2025 06:47:18 +0000
Message-ID: <392058.r3065760568@nixpkgs.nixlore.dev>
In-Reply-To: <392058@nixpkgs.nixlore.dev>
References: <392058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392058#pullrequestreview-3065760568
X-GitHub-Login: roastiek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Yeah, it is probably better. Other distributions are doing something similar, too.

One optional thing. Maybe add some check for any new `exec` option in new releases, so they will not be missed when updating. 

I have come with `if grep -E 'exec\s+"[-]?/s?bin/' -r $out; then echo "new unattended exec found"; exit 1; fi`.

Reviewed-by: roastiek <roastiek@users.noreply.github.com>
