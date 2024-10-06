From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ryujinx has been removed. Need to decide next steps.
Date: Sun, 06 Oct 2024 01:59:48 +0000
Message-ID: <345758.c2395257391@nixpkgs.nixlore.dev>
In-Reply-To: <345758@nixpkgs.nixlore.dev>
References: <345758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345758#issuecomment-2395257391
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without speaking to the general point of abandonware in Nixpkgs –

> First, "nothing happened to the source code" is at least a doubtful sentence. The original repo disappeared, the best we have is a backup. And, since at least the xz-incident, second-hand source code is less reliable.

We have a `git archive` tarball hosted on `archive.org` that matches the exact NAR hash from GitHub; there’s really no question about its authenticity and any mismatch would be immediately caught. We have plenty of `web.archive.org` in the tree serving a similar purpose.
