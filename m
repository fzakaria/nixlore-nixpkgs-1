From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pmtiles: 1.20.0 -> 1.21.0
Date: Mon, 16 Sep 2024 08:31:04 +0000
Message-ID: <340901.c2352301373@nixpkgs.nixlore.dev>
In-Reply-To: <340901@nixpkgs.nixlore.dev>
References: <340901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340901#issuecomment-2352301373
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > On darwin:
> > ```shell
> > pmtiles> Running phase: checkPhase
> > pmtiles> panic: open /etc/protocols: operation not permitted
> > pmtiles> goroutine 1 [running]:
> > pmtiles> modernc.org/libc/honnef.co/go/netdb.init.0()
> > pmtiles>        /private/tmp/nix-build-pmtiles-1.21.0.drv-0/source/vendor/modernc.org/libc/honnef.co/go/netdb/netdb.go:700 +0x6f3
> > pmtiles> FAIL   github.com/protomaps/go-pmtiles/pmtiles 0.031s
> > pmtiles> FAIL
> > ```
> 
> Thank you. Any ideas how to fix @sikmir ?

See https://github.com/NixOS/nixpkgs/pull/242721. From https://github.com/NixOS/nixpkgs/pull/209730#pullrequestreview-1241131454:
> So this should be good to go as-is.
