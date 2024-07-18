From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3*: backport fix for armv7l, aarch64, riscv64
Date: Thu, 18 Jul 2024 04:34:01 +0000
Message-ID: <325218.c2235312195@nixpkgs.nixlore.dev>
In-Reply-To: <325218@nixpkgs.nixlore.dev>
References: <325218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325218#issuecomment-2235312195
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the fix is also required on powerpc, and the conditional patching omits the fix there
