From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Vibe
Date: Fri, 24 Jan 2025 19:22:49 +0000
Message-ID: <368788.c2613228727@nixpkgs.nixlore.dev>
In-Reply-To: <368788@nixpkgs.nixlore.dev>
References: <368788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368788#issuecomment-2613228727
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is blocked again by this project not having support for `bun.lock` format which is what `bun.configHook` and `bun.fetchHook` uses in pr https://github.com/NixOS/nixpkgs/pull/376299, if you want to go that route please consider making an issue or a pr to switch from `bun.lockb` which is binary to `bun.lock` which is textbased.
