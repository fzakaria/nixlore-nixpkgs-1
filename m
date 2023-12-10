From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainer-list: make `github`, `githubId` mandatory fields
Date: Sun, 10 Dec 2023 12:26:56 +0000
Message-ID: <273220.c1848950908@nixpkgs.nixlore.dev>
In-Reply-To: <273220@nixpkgs.nixlore.dev>
References: <273220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273220#issuecomment-1848950908
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh I didn't realise it's only two users.. I'm surprised how it was optional for this long without anybody else not adding that info.

Well, if you tried to live according to the existing (github was documented as optional for years!) policy, you were regularly pressured to still add these entries (see https://github.com/NixOS/nixpkgs/pull/254299#discussion_r1323162658). So the question would be how many of these entries are actually fully voluntary.

Apart from that, if I hadn't looked something up in `maintainers/maintainer-list.nix`, I might not even have noticed that someone silently published data without consent, and subsequent committers might have counted me to those who provided the information voluntarily.
