From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.fetchCargoVendor: add allowGitDependencies; mdbook,mdbook-linkcheck: use fetchCargoVendor
Date: Tue, 28 Jan 2025 10:34:40 +0000
Message-ID: <377512.c2618610427@nixpkgs.nixlore.dev>
In-Reply-To: <377512@nixpkgs.nixlore.dev>
References: <377512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377512#issuecomment-2618610427
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, that's what I was thinking. It's not worth introducing a buildRustPackage flag for the three packages that would use it.
