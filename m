From: "jaekong" <jaekong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: swiftly
Date: Tue, 24 Sep 2024 11:13:56 +0000
Message-ID: <326073.c2370966268@nixpkgs.nixlore.dev>
In-Reply-To: <326073@nixpkgs.nixlore.dev>
References: <326073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326073#issuecomment-2370966268
X-GitHub-Login: jaekong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Going meta here: would this package make sense on Nix?

Personally, I used it because before Swift 6.0 release version, Embedded Swift was not included in release toolchains. Since Swift is a fastly evolving language and Nix is currently stuck on 5.8 - and even that is very unstable in terms of binary build caches - It made sense for me then. But now, Swift 6.0 official release does have all I need, and I use Xcode anyways (which is not available on Nix) so I already have Apple version of Swift 6.0.

But ultimately, In my opinion, it would be much better if Nix can handle all of it by itself.
