From: "vkravets" <vkravets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nodejs 20.19.0
Date: Tue, 13 May 2025 18:54:04 +0000
Message-ID: <402079.c2877620617@nixpkgs.nixlore.dev>
In-Reply-To: <402079@nixpkgs.nixlore.dev>
References: <402079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402079#issuecomment-2877620617
X-GitHub-Login: vkravets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kalbasit if you compare build logs here https://cache.nixos.org/log/8bpp0lhw1d725v6mz1j8jnspblpkbzly-nodejs-20.19.1.drv and yours... all yours errors related to ssl stack, and in the staging-next build it seems have new version of openssl.
In yours build openssl 3.3.3 in the staging-next 3.4.1, try to update it in yours flake also or build from source using overlay
or wait the release
