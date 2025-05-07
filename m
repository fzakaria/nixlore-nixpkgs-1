From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: introduce and use lib.packagesFromDirectoryRecursive
Date: Wed, 07 May 2025 18:52:24 +0000
Message-ID: <404686.r2822884048@nixpkgs.nixlore.dev>
In-Reply-To: <404686@nixpkgs.nixlore.dev>
References: <404686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404686#pullrequestreview-2822884048
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Ideally we should also instantiate (with builds and substitutions disabled) `release-cuda.nix` and `tests.cuda` on all platforms, including custom ``cudaCapabilities` for jetsons - but! As there's no automatic CI for this just yet, I propose we stick to the practice of "merge and wait for reports (watch nix-community hydra)"

Reviewed-by: SomeoneSerge <SomeoneSerge@users.noreply.github.com>
