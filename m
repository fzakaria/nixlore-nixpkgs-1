From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.fetchCargoVendor: add allowGitDependencies; mdbook,mdbook-linkcheck: use fetchCargoVendor
Date: Tue, 28 Jan 2025 10:15:27 +0000
Message-ID: <377512.c2618566793@nixpkgs.nixlore.dev>
In-Reply-To: <377512@nixpkgs.nixlore.dev>
References: <377512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377512#issuecomment-2618566793
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems fine.

It's pretty useful that we can set cargoDeps directly even inside buildRustPackage, so we don't have to add another boolean flag to buildRustPackage.
