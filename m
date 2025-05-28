From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postgresql: build fails in check step due to tzinfo newer than testdata calibration
Date: Wed, 28 May 2025 12:34:45 +0000
Message-ID: <411722.c2916148711@nixpkgs.nixlore.dev>
In-Reply-To: <411722@nixpkgs.nixlore.dev>
References: <411722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411722#issuecomment-2916148711
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. Attempt to build postgresql for aarch64_linux from nixpkgs commit [11cb351](https://github.com/NixOS/nixpkgs/commit/11cb3517b3af6af300dd6c055aeda73c9bf52c48).

This commit is the release tag. Don't rely on that tag ever, it's not useful. You'll want to rely on the relevant channels for 25.05, e.g. `nixpkgs-25.05-darwin`, `nixos-25.05` or `nixos-25.05-small`.

That being said, even on this commit (the tag), PG is already on 17.5 and builds fine on all platforms, aarch64-linux included.
