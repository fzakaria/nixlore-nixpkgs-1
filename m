From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python310Packages.twisted
Date: Tue, 01 Jul 2025 15:01:44 +0000
Message-ID: <261969.c3024422812@nixpkgs.nixlore.dev>
In-Reply-To: <261969@nixpkgs.nixlore.dev>
References: <261969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261969#issuecomment-3024422812
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like a flaky test is skipped and it builds on hydra pretty consistently, I looked back to 2025-01-16 build.

https://github.com/NixOS/nixpkgs/blob/3880b52b977943e966c64327dd027b98cc040b1a/pkgs/development/python-modules/twisted/default.nix#L116-L119
https://hydra.nixos.org/build/300498881
