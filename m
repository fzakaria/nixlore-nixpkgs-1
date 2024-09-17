From: "mogeko" <mogeko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RKE2 crashes on startup because of incorrect image
Date: Tue, 17 Sep 2024 19:11:36 +0000
Message-ID: <342593.c2356698289@nixpkgs.nixlore.dev>
In-Reply-To: <342593@nixpkgs.nixlore.dev>
References: <342593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342593#issuecomment-2356698289
X-GitHub-Login: mogeko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This bug occurred because the upstream RKE2 modified `scripts/version.sh`, and I will modify `update-script.sh` to fix this bug.

https://github.com/rancher/rke2/pull/6062/files#diff-d9002f82f23cc9b3c1545ec7d5ddfc3911aec8ba24d4e3d21c73f40355da2a16
