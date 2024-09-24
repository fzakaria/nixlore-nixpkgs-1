From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support for Coldcard (Coinkite's hardware wallet) in the "electrum" package
Date: Tue, 24 Sep 2024 13:17:27 +0000
Message-ID: <343899.c2371249908@nixpkgs.nixlore.dev>
In-Reply-To: <343899@nixpkgs.nixlore.dev>
References: <343899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343899#issuecomment-2371249908
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to add `safet` back in this PR:
https://github.com/NixOS/nixpkgs/pull/296487

but @prusnak informed me that: "it is a dead project and their poor code breaks Trezor integration", so I removed it. Don't think it will be added back in any time soon.
