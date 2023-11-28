From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-23.11] dnf5: 5.1.7 -> 5.1.8, re-enable tests, add man pages
Date: Tue, 28 Nov 2023 15:06:14 +0000
Message-ID: <270148.r1753139319@nixpkgs.nixlore.dev>
In-Reply-To: <270148@nixpkgs.nixlore.dev>
References: <270148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270148#pullrequestreview-1753139319
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

There is a hash mismatch 
```
error: hash mismatch in fixed-output derivation '/nix/store/g1dayv11jj4ab4q8dmhqw3fw3zgyqm1z-source.drv':
         specified: sha256-4ht2KraWKL774QPfZz1OgAuFtPVsMis9WiDS+QFP8JY=
            got:    sha256-1g3g+6EborZd2ppPMZcy0Wjv07zetATHb/sCkuZz5UM=
error: 1 dependencies of derivation '/nix/store/21i4vbpz75vdvik42kqwb6ppznckk9w7-dnf5-5.1.8.drv' failed to build
```
