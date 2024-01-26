From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlib: 1.3 -> 1.3.1
Date: Fri, 26 Jan 2024 17:51:54 +0000
Message-ID: <283179.c1912454188@nixpkgs.nixlore.dev>
In-Reply-To: <283179@nixpkgs.nixlore.dev>
References: <283179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283179#issuecomment-1912454188
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the changelog there is https://github.com/madler/zlib/commit/14a5f8f266c16c87ab6c086fc52b770b27701e01 but we do not seem to build `miniunz` so we should be good. I think we can drop the security flag.
