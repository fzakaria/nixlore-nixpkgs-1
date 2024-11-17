From: "sjamaan" <sjamaan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use pbkdf2 in luksFormat example in manual
Date: Sun, 17 Nov 2024 11:59:38 +0000
Message-ID: <324753.c2481224453@nixpkgs.nixlore.dev>
In-Reply-To: <324753@nixpkgs.nixlore.dev>
References: <324753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324753#issuecomment-2481224453
X-GitHub-Login: sjamaan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is only relevant if you intend to store `/boot` on LUKS, which is not a recommended configuration. We do this in the graphical installer because calamares makes it difficult to do it the way we actually want to. Expect this to change in the future. Given that Argon2 is the better KDF, I'm strongly opposed to this change in the manual.

I'm using full disk encryption on the entire disk, and followed the instructions in the manual (IIRC to the letter), and ended up with a broken setup. I think it's a good idea to at least put a warning in that grub can't boot from such a partition.
