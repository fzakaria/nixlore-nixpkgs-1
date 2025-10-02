From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] stdenv: pURL implementation
Date: Thu, 02 Oct 2025 15:13:13 +0000
Message-ID: <421125.c3361675261@nixpkgs.nixlore.dev>
In-Reply-To: <421125@nixpkgs.nixlore.dev>
References: <421125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421125#issuecomment-3361675261
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since the [pURL support](https://github.com/CVEProject/cve-schema/pull/407) in the new CVE format seems to only support a single `packageURL` in the `affected` section

'affected' is an array, so you can mark both as 'affected'

> a correct pURL like `pkg:cpan/HMBRAND/DBI` would give a false negative for a hypothetical vulnerability that effects versions 1.643 through 1.644.
> 
> I think we should wait adding pURLs to `perl-packages.nix` until this concern has been resolved in the CPAN pURL specification.

I agree this is rather unfortunate, but it still seems better to have them than not imho.
