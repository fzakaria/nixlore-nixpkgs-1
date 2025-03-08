From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: jdk for darwin/aarch64
Date: Sat, 08 Mar 2025 00:47:53 +0000
Message-ID: <387516.c2707812624@nixpkgs.nixlore.dev>
In-Reply-To: <387516@nixpkgs.nixlore.dev>
References: <387516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387516#issuecomment-2707812624
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIK nixpkgs is not allowed to use XCode directly, since users would have to always add XCode to the store.
There's `darwin.xcbuild` that tries to emulate how XCode works, but I doubt it's enough in this situation. (I haven't tried, though)
