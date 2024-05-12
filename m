From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ssh-mitm:_3.0.2_=E2=86=92_4.1.1?=
Date: Sun, 12 May 2024 12:20:30 +0000
Message-ID: <308093.c2106228506@nixpkgs.nixlore.dev>
In-Reply-To: <308093@nixpkgs.nixlore.dev>
References: <308093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308093#issuecomment-2106228506
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@D3vil0p3r The fix was to put `setuptools` as `propagatedBuildInputs`, if not `pkg_resources` is not available for `ssh-mitm-askpass`

There might be a better way to fix it tho, I'd need to dig into Python attributes.
