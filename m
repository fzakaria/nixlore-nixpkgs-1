From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gcc: Darwin cross-compiler build fixes
Date: Sun, 03 Dec 2023 01:15:46 +0000
Message-ID: <271787.c1837300070@nixpkgs.nixlore.dev>
In-Reply-To: <271787@nixpkgs.nixlore.dev>
References: <271787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271787#issuecomment-1837300070
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also confirmed the following `pkgsCross.{avr,gnu64}.buildPackages.gcc` versions built:
* aarch64-darwin: 12, 13; and
* x86_64-darwin: 6, 7, 8, 9, 10, 11, 12, 13.
