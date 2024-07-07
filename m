From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ceptre: move to by-name; add license field; cleanup; update to 0-unstable-2024-8-26
Date: Sun, 07 Jul 2024 17:56:46 +0000
Message-ID: <325113.r2161900359@nixpkgs.nixlore.dev>
In-Reply-To: <325113@nixpkgs.nixlore.dev>
References: <325113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325113#pullrequestreview-2161900359
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it possible that rev bumping of this can be automated via a `passthru.updateScript { }`? Would be great so that it doesn't require manual bumping, especially if its a simple drv
