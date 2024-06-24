From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_lighthouse:_4.6.0_=E2=86=92_5.2.0?=
Date: Mon, 24 Jun 2024 08:54:10 +0000
Message-ID: <322106.c2185963029@nixpkgs.nixlore.dev>
In-Reply-To: <322106@nixpkgs.nixlore.dev>
References: <322106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322106#issuecomment-2185963029
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build fails on ofborg:
```
For more information about this error, try `rustc --explain E0658`.
Couldn't compile the test.
failures:
    common/lighthouse_metrics/src/lib.rs - (line 22)
```
