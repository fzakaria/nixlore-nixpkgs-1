From: "michaelBelsanti" <michaelBelsanti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Grayjay Desktop
Date: Wed, 15 Jan 2025 01:09:31 +0000
Message-ID: <366543.c2591424285@nixpkgs.nixlore.dev>
In-Reply-To: <366543@nixpkgs.nixlore.dev>
References: <366543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366543#issuecomment-2591424285
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I packaged it from source here: https://codeberg.org/quasigod/nur/src/branch/main/packages/grayjay-desktop/default.nix

~~\* It currently pulls the cef directory from the binary. FUTO has hit their Github LFS limit, which is preventing it from being built. I'll change this once they fix that.~~ **No longer true, the LFS issue was resolved by using the GitLab repo.**

There are still some small patches that I'll try to upstream. I'll probably package the next version whether or not my PRs get merged. In the meantime, you should be able to install it from my flake.
