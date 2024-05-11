From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ssh-mitm:_3.0.2_=E2=86=92_4.1.1?=
Date: Sat, 11 May 2024 14:38:38 +0000
Message-ID: <308093.c2105890024@nixpkgs.nixlore.dev>
In-Reply-To: <308093@nixpkgs.nixlore.dev>
References: <308093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308093#issuecomment-2105890024
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When running `ssh-mitm-askpass` I get:
```
ERROR:root:tkinter not installed!
```
probably some dependency is missing?

Furthermore, why `setuptools` is in `propagatedBuildInputs`?
