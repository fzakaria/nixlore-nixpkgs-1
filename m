From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_vector:_0.34.0_=E2=86=92_0.34.1?=
Date: Mon, 20 Nov 2023 10:16:32 +0000
Message-ID: <267981.c1818755151@nixpkgs.nixlore.dev>
In-Reply-To: <267981@nixpkgs.nixlore.dev>
References: <267981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267981#issuecomment-1818755151
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada It did compile on my box when I tested this, but then the new Rust version landed in #263535.

Luckily, I'd already found the fix with `.0`, so pushed up #268682.
