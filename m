From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild` hangs when building/switching system
Date: Sun, 31 Aug 2025 11:35:42 +0000
Message-ID: <319440.c3240073017@nixpkgs.nixlore.dev>
In-Reply-To: <319440@nixpkgs.nixlore.dev>
References: <319440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319440#issuecomment-3240073017
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just hit this, and repair doesn't help. No obvious hints in the log about what's broken. `systemctl list-jobs` says "No jobs running".
