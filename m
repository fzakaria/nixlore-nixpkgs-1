From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixVersions.nix_2_18: 2.18.4 -> 2.18.5
Date: Wed, 10 Jul 2024 18:37:15 +0000
Message-ID: <325929.c2221187971@nixpkgs.nixlore.dev>
In-Reply-To: <325929@nixpkgs.nixlore.dev>
References: <325929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325929#issuecomment-2221187971
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It’d be great to get this in so that Darwin users don’t have a broken sandbox with the default version. [The diff](https://github.com/NixOS/nix/compare/2.18.4...2.18.5) is very small; the only part that should even apply to a Linux build is a simple fix for build directory clean‐up that broke with the sandboxing patch that also broke the Darwin sandbox.
