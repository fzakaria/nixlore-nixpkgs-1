From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libpsl: don't depend on python when we cross compile
Date: Wed, 25 Sep 2024 12:01:09 +0000
Message-ID: <344211.c2373885545@nixpkgs.nixlore.dev>
In-Reply-To: <344211@nixpkgs.nixlore.dev>
References: <344211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344211#issuecomment-2373885545
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This won't work, because Python's meta.platforms lists platforms Python can be built for, but it can't encode that it can't be _cross compiled_ to those platforms. For example, Python supports being built natively on NetBSD, but not being cross compiled to it. We need a separate list of which platforms Python supports being cross compiled to.

Ok. I don't want to spend more time on fixing this. I will disable cross-compilation in the nix repository until someone else fixes this.
