From: "fugidev" <fugidev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchYarnBerryDeps: "bad certificate format" error on macOS
Date: Wed, 18 Jun 2025 08:59:56 +0000
Message-ID: <415328.c2983312664@nixpkgs.nixlore.dev>
In-Reply-To: <415328@nixpkgs.nixlore.dev>
References: <415328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415328#issuecomment-2983312664
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This should be solved after [#401942](https://github.com/NixOS/nixpkgs/pull/401942) hits the non-staging branches.

I tried it on staging-next and it seems like it isn't fixed, unfortunately.

But yes, it is only a problem with sandbox enabled. If anyone has further ideas for troubleshooting, I'd gladly help, but so far I'm stabbing in the dark.

Edit: `cat "$NIX_SSL_CERT_FILE"` in the fetcher's buildPhase does work (even on master).
