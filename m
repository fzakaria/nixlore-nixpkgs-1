From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam crashes when opened
Date: Wed, 20 Dec 2023 03:56:37 +0000
Message-ID: <275384.c1863808464@nixpkgs.nixlore.dev>
In-Reply-To: <275384@nixpkgs.nixlore.dev>
References: <275384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275384#issuecomment-1863808464
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just for clarification, https://github.com/NixOS/nixpkgs/commit/195248b6c101f3d58002d5c7e15be38231780786 doesn't work for me, but it's parent 452b8162ecc995793d906cde424b652fa3dd1314 does work. I am testing with `nix run nixpkgs/HASH#steam` though, so it may have different results when installed.
