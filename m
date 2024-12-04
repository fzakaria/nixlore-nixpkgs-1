From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nuget-to-nix: Generated file not formatted
Date: Wed, 04 Dec 2024 20:28:24 +0000
Message-ID: <358025.c2518495016@nixpkgs.nixlore.dev>
In-Reply-To: <358025@nixpkgs.nixlore.dev>
References: <358025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358025#issuecomment-2518495016
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> what I usually do is `touch deps.nix`, `nugetDeps = ./deps.nix` and then `$(nix-build --no-out-link -A pkg.fetch-deps)`.

Ah, well sibling detection _would_ actually work in that scenario. But I agree, new packages are a non-issue.
