From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: fix build on riscv64 and ppc64
Date: Sun, 10 Mar 2024 13:51:27 +0000
Message-ID: <294508.c1987240134@nixpkgs.nixlore.dev>
In-Reply-To: <294508@nixpkgs.nixlore.dev>
References: <294508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294508#issuecomment-1987240134
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It has not been backported yet. 

Yes, it has - it's at the top of the systemd-stable HEAD: https://github.com/systemd/systemd-stable/commit/f85d2c6d1023b1fe558142440b1d63c4fc5f7c98 . Not part of a systemd-stable release yet, but to be expected.

So in that case, I'm fine with this hitting master. Please update the comment though alongside the patch, to mention it is on systemd-stable and the main branch, and we should drop this patch on a future bump.
