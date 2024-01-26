From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sdcc: 4.2.0 -> 4.4.0
Date: Fri, 26 Jan 2024 21:52:27 +0000
Message-ID: <265651.c1912743748@nixpkgs.nixlore.dev>
In-Reply-To: <265651@nixpkgs.nixlore.dev>
References: <265651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265651#issuecomment-1912743748
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks to @carlossless, libfx2 got a proper fix.
I've bumped the version here and it'll build now.

However, we still need #259629 to be merged in order to make all dependants build.
