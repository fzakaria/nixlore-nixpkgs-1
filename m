From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.gpg: fixed build
Date: Tue, 05 Mar 2024 21:00:14 +0000
Message-ID: <292887.r1918125573@nixpkgs.nixlore.dev>
In-Reply-To: <292887@nixpkgs.nixlore.dev>
References: <292887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292887#pullrequestreview-1918125573
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think you may have accidentally committed the test examples :) Could you remove them? 

Otherwise, it works
```r
[ins] r$> gpg::gpg_info()
$gpgconf
[1] "/nix/store/4x8gd05ld93qf021f7ksws7iy3m2xlz2-gnupg-2.4.4/bin/gpgconf"

$gpg
[1] "/nix/store/4x8gd05ld93qf021f7ksws7iy3m2xlz2-gnupg-2.4.4/bin/gpg"

$version
[1] ‘2.4.4’

$home
[1] "/home/kupac/.gnupg"

$gpgme
[1] ‘1.23.2’

```
