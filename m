From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python311Packages.tikzplotlib
Date: Sat, 17 Feb 2024 21:43:36 +0000
Message-ID: <289305.c1950386454@nixpkgs.nixlore.dev>
In-Reply-To: <289305@nixpkgs.nixlore.dev>
References: <289305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289305#issuecomment-1950386454
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream seems to warn the users that their development efforts are low at the moment, so I think we need to provide an intermediate, Nixpkgs solution. We can provide a `python311Packages.matplotlib3_6` that will be used just for `tikzplotlib`.
