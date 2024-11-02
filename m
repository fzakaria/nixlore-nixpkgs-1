From: "akgrant43" <akgrant43@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: magick unable to access configure file
Date: Sat, 02 Nov 2024 19:09:01 +0000
Message-ID: <353169.c2453099198@nixpkgs.nixlore.dev>
In-Reply-To: <353169@nixpkgs.nixlore.dev>
References: <353169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353169#issuecomment-2453099198
X-GitHub-Login: akgrant43
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/353197

I tried to run the package tests as described at [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests), the first run produced a summary of 214 run, 20 skipped and 7 failed.  I then attempted to run the tests on the master branch to see if the number had increased, however it just printed the paths that were built.  What am I missing?
