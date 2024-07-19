From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] octave: 8.4.0 -> 9.2.0
Date: Fri, 19 Jul 2024 09:20:42 +0000
Message-ID: <328318.c2238738171@nixpkgs.nixlore.dev>
In-Reply-To: <328318@nixpkgs.nixlore.dev>
References: <328318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328318#issuecomment-2238738171
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When testing locally with an `octave.withPackages` environment, the `ncarray` update is good.

However when trying to build locally an octave environment with netcdf, I get the same error as reported in https://github.com/NixOS/nixpkgs/pull/260574 ... I think this is fixable, but I'm not sure how to tell octave where our netcdf shared object is located. For reference:

https://sourceforge.net/p/octave/netcdf/ci/master/tree/src/
