From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inochi-creator: init at 0.8.4, inochi-session: init at 0.8.3
Date: Wed, 21 Feb 2024 21:49:07 +0000
Message-ID: <288841.c1958034148@nixpkgs.nixlore.dev>
In-Reply-To: <288841@nixpkgs.nixlore.dev>
References: <288841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288841#issuecomment-1958034148
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know if @lionello will respond or not, but I think that this current implementation of `dub-to-nix` and `buildDubPackage` is good enough for now, and if needed, it could be swapped out for something better.
When this is merged I'll try to open PRs which add more `dub`-based D packages, and we'll see if the builder or fetcher need extra improvements.
