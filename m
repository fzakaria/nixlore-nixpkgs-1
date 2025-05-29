From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/terminfo:_ignore_packages_with_incompatib?= =?utf-8?q?le_platforms_in_all-te=E2=80=A6?=
Date: Thu, 29 May 2025 07:29:34 +0000
Message-ID: <411317.c2918564601@nixpkgs.nixlore.dev>
In-Reply-To: <411317@nixpkgs.nixlore.dev>
References: <411317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411317#issuecomment-2918564601
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, right, I see.

I think you want to use `lib.meta.availableOn` then, instead of reimplementing that logic.
