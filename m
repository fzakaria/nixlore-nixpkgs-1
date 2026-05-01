From: "cpu" <cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hickory-dns (trust-dns) should be built with `dns-over-rustls` and `dns-over-https-rustls` features enabled
Date: Fri, 01 May 2026 16:13:14 +0000
Message-ID: <358831.c4360274033@nixpkgs.nixlore.dev>
In-Reply-To: <358831@nixpkgs.nixlore.dev>
References: <358831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358831#issuecomment-4360274033
X-GitHub-Login: cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `dns-over-rustls`/`dns-over-https-rustls` features no long exist in 0.25/0.26, and the current derivation includes the `-ring` features for supporting DoT,DoQ,DoH2 with rustls+ring: https://github.com/NixOS/nixpkgs/blob/9dc89b1672e4f4c14ca095342488c14b41fe2f33/pkgs/by-name/hi/hickory-dns/package.nix#L23-L32

I think this issue could be closed.
