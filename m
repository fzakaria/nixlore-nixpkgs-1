From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages: fix wasm with common opts
Date: Sun, 04 Aug 2024 12:55:14 +0000
Message-ID: <332170.c2267533766@nixpkgs.nixlore.dev>
In-Reply-To: <332170@nixpkgs.nixlore.dev>
References: <332170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332170#issuecomment-2267533766
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 @vcunat Hi! Can this two checks for firefox on darwin be skipped? This fix should fix issue with https://github.com/NixOS/nixpkgs/pull/330316
Both firefox and thunderbird builds fine with [current commit](https://github.com/NixOS/nixpkgs/pull/332170/commits/0b07b7e4b7a0d6d160e8b1a2296105d1e7a8719e) on my machine and by ofborg too
