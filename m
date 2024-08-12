From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stats: build from source
Date: Mon, 12 Aug 2024 09:56:44 +0000
Message-ID: <333546.c2283548672@nixpkgs.nixlore.dev>
In-Reply-To: <333546@nixpkgs.nixlore.dev>
References: <333546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333546#issuecomment-2283548672
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matteo-pacini Yeah, that's unfortunate. AFAIK we can't really use the Apple Xcode on Nix? I made the commands more "friendly" to Facebook's `xcbuild`, which doesn't have the `archive` feature but does have the `build` one. It's also more "friendly" to Nix since I got rid of Ditto.
