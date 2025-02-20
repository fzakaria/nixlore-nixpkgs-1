From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: postgresql on darwin with tests enabled
Date: Thu, 20 Feb 2025 07:15:26 +0000
Message-ID: <371242.c2670648006@nixpkgs.nixlore.dev>
In-Reply-To: <371242@nixpkgs.nixlore.dev>
References: <371242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371242#issuecomment-2670648006
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is now happening for aarch64-darwin on hydra as well:
https://hydra.nixos.org/eval/1812132?filter=postgresql%5C_&compare=1812115#tabs-now-fail

Edit: Rebuilding seems to have fixed it. The failing builds where `postgresql_15`, `postgresql_17` and `postgresql_17_jit`, IIRC. So there is some flakiness in play as well.
