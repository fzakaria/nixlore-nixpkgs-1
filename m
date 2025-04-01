From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] protonvpn-gui: 4.8.2 -> 4.9.5
Date: Tue, 01 Apr 2025 15:33:46 +0000
Message-ID: <384058.c2769777651@nixpkgs.nixlore.dev>
In-Reply-To: <384058@nixpkgs.nixlore.dev>
References: <384058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384058#issuecomment-2769777651
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With https://github.com/NixOS/nixpkgs/issues/307462#issuecomment-2750133149 works without the kill switch (no ipv6 still). There should be something we can do that doesn't require setting `checkReversePath = "loose"` for everything?

Similar issue for mullvad
https://github.com/NixOS/nixpkgs/issues/113589
https://github.com/NixOS/nixpkgs/commit/15119b82443c3e4f4ad310fc0b351481a4e6247b
