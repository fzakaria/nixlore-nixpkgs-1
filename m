From: "matklad" <matklad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_24.05_=E2=80=94_Feature_Freeze_&_Release_Blockers?=
Date: Fri, 12 Apr 2024 10:04:42 +0000
Message-ID: <303286.c2051457176@nixpkgs.nixlore.dev>
In-Reply-To: <303286@nixpkgs.nixlore.dev>
References: <303286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303286#issuecomment-2051457176
X-GitHub-Login: matklad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Vivaldi browser is currently broken with qt 6:

https://github.com/NixOS/nixpkgs/pull/286522#issuecomment-1960433519

I have a hacky PR which fixes this issue by allowing the user to explicitly opt-into plasma 6:

https://github.com/NixOS/nixpkgs/pull/292148

Would be good to fix this properly though, but I am unlikely to do that.
