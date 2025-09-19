From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wikiman: build actual sources
Date: Fri, 19 Sep 2025 12:43:55 +0000
Message-ID: <414184.c3312059846@nixpkgs.nixlore.dev>
In-Reply-To: <414184@nixpkgs.nixlore.dev>
References: <414184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414184#issuecomment-3312059846
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package runs without prepackaged sources and in fact it can read manpages just fine, it's just that other documentation sources (e.g. ArchWiki) need to be manually installed at the moment and ideally we'd like to install it declaratively through some means - not necessarily by making a new package but maybe through overriding the package, for example
