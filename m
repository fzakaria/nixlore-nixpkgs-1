From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2024-06-24
Date: Wed, 03 Jul 2024 09:54:08 +0000
Message-ID: <322145.c2205611081@nixpkgs.nixlore.dev>
In-Reply-To: <322145@nixpkgs.nixlore.dev>
References: <322145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322145#issuecomment-2205611081
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've had a bit of trouble fixing the `rocmPackages_6` packages issue with Python3.12 lacking `distutils`. The attempt is at https://github.com/NixOS/nixpkgs/pull/324235 . In any case the package could use an update. CC Maintainers:

@acowley @lovesegfault @Madouura @Flakebi @mschwaig
