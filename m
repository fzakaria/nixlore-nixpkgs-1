From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `pkgsi686Linux.nodejs`
Date: Wed, 08 Jan 2025 17:23:38 +0000
Message-ID: <372160.c2578219381@nixpkgs.nixlore.dev>
In-Reply-To: <372160@nixpkgs.nixlore.dev>
References: <372160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372160#issuecomment-2578219381
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could be related to https://github.com/NixOS/nixpkgs/pull/371149/commits/7cc9725b0b21b1495353b25750f20e362f3b4050, could you try reverting that and see if that changes things for you? EDIT: actually, looking at the commit content, that's probably unrelated, sorry for the noise
