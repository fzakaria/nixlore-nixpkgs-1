From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python3Packages.pytest-tap:_3.3_=E2=86=92_3.5?=
Date: Thu, 08 May 2025 15:58:19 +0000
Message-ID: <402722.c2863559474@nixpkgs.nixlore.dev>
In-Reply-To: <402722@nixpkgs.nixlore.dev>
References: <402722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402722#issuecomment-2863559474
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The resulting package only ships metadata, that's why the import fails.

```
lib/
lib/python3.12/
lib/python3.12/site-packages/
lib/python3.12/site-packages/pytest_tap-3.5.dist-info/
lib/python3.12/site-packages/pytest_tap-3.5.dist-info/METADATA
lib/python3.12/site-packages/pytest_tap-3.5.dist-info/RECORD
lib/python3.12/site-packages/pytest_tap-3.5.dist-info/WHEEL
lib/python3.12/site-packages/pytest_tap-3.5.dist-info/entry_points.txt
lib/python3.12/site-packages/pytest_tap-3.5.dist-info/licenses/
lib/python3.12/site-packages/pytest_tap-3.5.dist-info/licenses/AUTHORS
lib/python3.12/site-packages/pytest_tap-3.5.dist-info/licenses/LICENSE
nix-support/
nix-support/propagated-build-inputs
```
