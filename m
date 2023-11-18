From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] protonvpn-gui: 1.12.0 -> 4.1.0-unstable-2023-10-25, protonvpn-gui_legacy: init at 1.12.0
Date: Sat, 18 Nov 2023 13:47:48 +0000
Message-ID: <267259.c1817514405@nixpkgs.nixlore.dev>
In-Reply-To: <267259@nixpkgs.nixlore.dev>
References: <267259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267259#issuecomment-1817514405
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One more thing to consider, though: it seems that the version tags for `proton-core` and `proton-vpn-logger` have been removed upstream. I had to replace the version with revision numbers in the respective derivations.

Oh well, that's something I did not expect and it's horrid. But well, going to do my best in updating the PR then.

In the end, I think I will have to rely on the commit sha instead of the version for all of the components, because if they keep removing tags, then this PR will always be defective at some point.
