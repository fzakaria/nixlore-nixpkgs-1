From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mlibc: init at 7.0.0
Date: Sun, 06 Jul 2025 07:21:11 +0000
Message-ID: <371092.c3041079755@nixpkgs.nixlore.dev>
In-Reply-To: <371092@nixpkgs.nixlore.dev>
References: <371092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371092#issuecomment-3041079755
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Let me know how the arch testing goes.

The PR description has a checklist on arch testing, I will test static on non-x86_64 next. I've fixed the loongarch64 issue but I'll add that patch here after it's been merged into Managarm's gcc tree. For m68k, I had a patch for upstream ~4 months ago (but didn't submit) and if I find that, it should be a simple fix as well. What scares me is the i686 and riscv64 issues
