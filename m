From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] protonvpn-gui: 1.12.0 -> 4.1.0-unstable-2023-10-25, protonvpn-gui_legacy: init at 1.12.0
Date: Sat, 18 Nov 2023 21:22:55 +0000
Message-ID: <267259.c1817646154@nixpkgs.nixlore.dev>
In-Reply-To: <267259@nixpkgs.nixlore.dev>
References: <267259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267259#issuecomment-1817646154
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In the end, I think I will have to rely on the commit sha instead of the version for all of the components, because if they keep removing tags, then this PR will always be defective at some point.

https://github.com/ProtonVPN/proton-vpn-gtk-app/issues/6
There is already an issue, I'm in contact with them if this can be addressed soon as it makes packaging/maintaining it harder ✌🏻 (but commit-hashes are fine for now, I might had some cache when I did my review today why I didn't catch it)
