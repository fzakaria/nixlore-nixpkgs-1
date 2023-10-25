From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wineWow64Packages.unstable: 8.17 -> 8.20
Date: Wed, 25 Oct 2023 15:09:55 +0000
Message-ID: <263016.c1779500670@nixpkgs.nixlore.dev>
In-Reply-To: <263016@nixpkgs.nixlore.dev>
References: <263016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263016#issuecomment-1779500670
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm Darwin patches need updating?…

wine64 or wineWoW64? The latter is known not to build on Darwin. It’s on my list of things to fix, but it’s been a lower priority compared towards making sure the next staging cycle goes smoothly with the LLVM upgrade.

If it’s due to the SDK-related patches, I can look at updating those or just give up and use the 11.0 SDK.
