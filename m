From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustPlatform.importCargoLock: allow duplicated packages with git.
Date: Mon, 27 Jan 2025 17:17:27 +0000
Message-ID: <282798.c2616415313@nixpkgs.nixlore.dev>
In-Reply-To: <282798@nixpkgs.nixlore.dev>
References: <282798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282798#issuecomment-2616415313
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But, since there are so few of these packages, it shouldn't be too hard to fix them.

If you want to do the fixing yourself, I recommend not hardcoding `$cargoDepsCopy/registry/some-package-*`, but just using `$cargoDepsCopy/*/some-package-*`, so they won't depend on the exact naming.
