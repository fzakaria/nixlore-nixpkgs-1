From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/terminfo:_ignore_packages_with_incompatib?= =?utf-8?q?le_platforms_in_all-te=E2=80=A6?=
Date: Wed, 28 May 2025 21:24:40 +0000
Message-ID: <411317.c2917650019@nixpkgs.nixlore.dev>
In-Reply-To: <411317@nixpkgs.nixlore.dev>
References: <411317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411317#issuecomment-2917650019
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wait, but this is a test? Why are you evaluating nixos tests in order to evaluate your system closure? Something weird is going on here.

Also, only ghostty, the one that we built from source and is available on both linux and darwin, is included when you set `enableAllTerminfo = true`, not ghostty-bin, which is only available on darwin.

So maybe you just want to use ghostty instead of ghostty-bin ?
