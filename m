From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] isa-l: 2.31.0 -> 2.31.0-unstable-2024-04-25 to fix compilation on aarch64-darwin
Date: Wed, 23 Oct 2024 16:51:15 +0000
Message-ID: <350167.c2432845250@nixpkgs.nixlore.dev>
In-Reply-To: <350167@nixpkgs.nixlore.dev>
References: <350167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350167#issuecomment-2432845250
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Still failing apparently :/

I didn't change the `python3Package.isal` package, but added two functionality test to `isa-l.tests`. Could you help check if `isa-l.tests.igzip-compression` and `isa-l.tests.igzip-decompression` builds on `aarch64-darwin`?

> Here is the log: > https://paste.glepage.com/upload/snail-spider-rat

Thank fou for the build log! It shows that `python3Packages.isal` fails the checks, which might indicate the functionality issue of `isa-l` (`isa-l` might be built but not functioning properly).
