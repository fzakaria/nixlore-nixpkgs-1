From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grafana: cross-compilation x86-64 -> aarch64 fails
Date: Sat, 07 Jun 2025 11:28:26 +0000
Message-ID: <412386.c2952375553@nixpkgs.nixlore.dev>
In-Reply-To: <412386@nixpkgs.nixlore.dev>
References: <412386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412386#issuecomment-2952375553
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> passthru is fine, but the scope in pkgs/by-name/ya/yarn-berry/fetcher/default.nix is not spliced correctly

It would trivially be spliced correctly if it were a standalone package. Maybe makeScopeWithSplicing would also work, but I don't know how..
