From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_sile:_0.14.17_=E2=86=92_0.15.5?=
Date: Mon, 04 Nov 2024 10:58:15 +0000
Message-ID: <323256.c2454406206@nixpkgs.nixlore.dev>
In-Reply-To: <323256@nixpkgs.nixlore.dev>
References: <323256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323256#issuecomment-2454406206
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK I also tested my update PR on a Darwin machine, and I was even able to cleanup the `NIX_LDFLAGS` variable and pretty much all the hooks that bothered me long ago, along a few `nativeBuildInputs`. Please see https://github.com/NixOS/nixpkgs/pull/353607#pullrequestreview-2412751869 .
