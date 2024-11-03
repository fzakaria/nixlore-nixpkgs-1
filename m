From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_freedv:_clean_up_and_add_pre=E2=80=90release_ve?= =?utf-8?q?rsion?=
Date: Sun, 03 Nov 2024 15:06:17 +0000
Message-ID: <353355.c2453459982@nixpkgs.nixlore.dev>
In-Reply-To: <353355@nixpkgs.nixlore.dev>
References: <353355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353355#issuecomment-2453459982
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I might have underestimated the complexity of this task. The pre‐release does not yet support using an external Opus and RADE. This will probably require a patch for `CMakeLists.txt`, or waiting for upstream to fix it.
