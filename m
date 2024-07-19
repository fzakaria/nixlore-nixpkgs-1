From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] octave: 8.4.0 -> 9.2.0
Date: Fri, 19 Jul 2024 08:34:00 +0000
Message-ID: <328318.c2238660722@nixpkgs.nixlore.dev>
In-Reply-To: <328318@nixpkgs.nixlore.dev>
References: <328318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328318#issuecomment-2238660722
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes don't show anything too interesting for the build system:

https://octave.org/NEWS-9.html

Also build log by ofborg looks good.

However these `nixpkgs-review` failures are new:

- `octavePackages.ncarray`: Pushed an update commit, we'll see if it helps @ofborg build octavePackages.ncarray
- `octavePackages.netcdf`: Same as above, let's let @ofborg build octavePackages.netcdf
- `octavePackages.fits`: Haven't been updated since 2015 - perhaps we should mark it as broken? cc @KarlJoad
