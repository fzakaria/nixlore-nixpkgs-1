From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python312Packages.craft-providers: 1.24.0 -> 1.24.1
Date: Tue, 09 Jul 2024 12:37:00 +0000
Message-ID: <325601.c2217577484@nixpkgs.nixlore.dev>
In-Reply-To: <325601@nixpkgs.nixlore.dev>
References: <325601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325601#issuecomment-2217577484
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failure for `devpi-client` seems unrelated - it seems to be missing `packaging-legacy` in the runtime dependencies, which doesn't appear to be packaged in nix.
