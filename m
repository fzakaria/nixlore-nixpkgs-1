From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/man-db:_fix_cross=E2=80=90compilation?=
Date: Mon, 09 Jun 2025 15:40:14 +0000
Message-ID: <415044.c2956168548@nixpkgs.nixlore.dev>
In-Reply-To: <415044@nixpkgs.nixlore.dev>
References: <415044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415044#issuecomment-2956168548
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that I couldn’t find anyone customizing that setting in a way that would break this in practice, so it’s probably fine. I’d expect the OpenSSH module already doing the same thing to be more problematic.
