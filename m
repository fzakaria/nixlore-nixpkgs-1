From: "charlycoste" <charlycoste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] symfony-cli: add nssTools as a runtime dependency
Date: Sun, 07 Jan 2024 20:23:49 +0000
Message-ID: <279252.c1880161561@nixpkgs.nixlore.dev>
In-Reply-To: <279252@nixpkgs.nixlore.dev>
References: <279252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279252#issuecomment-1880161561
X-GitHub-Login: charlycoste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM, but I'd like someone else to review this. I'm totally unsure about the `libexec` location.

Sure ! Let’s wait for a second opinion.

But actually, I just named "libexec" just like [`$out/libexec/composer/composer.phar`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/php/pkgs/composer-phar.nix#L34) or [`makeWrapper $out/bin/anbox $out/libexec/anbox-session-manager`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/anbox/default.nix#L148)
