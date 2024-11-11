From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/9]_adns:_clean=E2=80=90ups_and_fixes?=
Date: Mon, 11 Nov 2024 22:18:18 +0000
Message-ID: <355171.r2428260443@nixpkgs.nixlore.dev>
In-Reply-To: <355171@nixpkgs.nixlore.dev>
References: <355171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355171#pullrequestreview-2428260443
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

looks good. would be nice to upstream so not have to carry the patch.

built fine on x64 darwin and verified that linking hello.c to the library correctly loads and everything looks good in `otool -L`.

Reviewed-by: paparodeo <paparodeo@users.noreply.github.com>
