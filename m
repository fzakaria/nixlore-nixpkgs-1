From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lua51Packages.nfd: fix module not loading
Date: Sat, 04 May 2024 12:15:13 +0000
Message-ID: <309026.c2094143450@nixpkgs.nixlore.dev>
In-Reply-To: <309026@nixpkgs.nixlore.dev>
References: <309026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309026#issuecomment-2094143450
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

could you run the tests to prevent further regressions please ? there seems to be busted tests. If that proves too hard, you could at least require the module. There are examples in lua/overrides.nix
