From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: add -Wno-error=format-overflow if isPower
Date: Sun, 21 Jan 2024 18:54:24 +0000
Message-ID: <282607.c1902727185@nixpkgs.nixlore.dev>
In-Reply-To: <282607@nixpkgs.nixlore.dev>
References: <282607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282607#issuecomment-1902727185
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm happy shipping a arch-specific override, but it should have a comment alongside pointing to the upstream PR, so we know why it's there and when we can drop it.

Is there any way to reproduce this without a riscv or power computer?
