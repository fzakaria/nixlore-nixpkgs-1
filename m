From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireless-regdb: 2023.09.01 -> 2024.01.23
Date: Tue, 06 Feb 2024 11:30:55 +0000
Message-ID: <286012.c1929326751@nixpkgs.nixlore.dev>
In-Reply-To: <286012@nixpkgs.nixlore.dev>
References: <286012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286012#issuecomment-1929326751
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sent the report upstream about new missing pubkey in `crda` side: https://lore.kernel.org/linux-wireless/ZcIXGjzrZrXPCBcp@nz.home/

While at it proposed the addition of `crda` to testsuite to have a better chance to catch it next time:
- https://github.com/NixOS/nixpkgs/pull/286730
