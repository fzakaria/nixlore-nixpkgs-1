From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Systemd netboot
Date: Mon, 11 Dec 2023 18:49:16 +0000
Message-ID: <270611.r1775946965@nixpkgs.nixlore.dev>
In-Reply-To: <270611@nixpkgs.nixlore.dev>
References: <270611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270611#pullrequestreview-1775946965
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

It's just occurred to me that this would probably break switching configs in the booted system, since /sysroot _won't_ exist in stage-2. We should probably test this, and if my suspicion is correct, work out how to get around it (maybe an initrd-specific mount unit?)
