From: "wrbbz" <wrbbz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: telepresence2: package build incomplete
Date: Sat, 12 Jul 2025 21:27:54 +0000
Message-ID: <424252.c3066060614@nixpkgs.nixlore.dev>
In-Reply-To: <424252@nixpkgs.nixlore.dev>
References: <424252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424252#issuecomment-3066060614
X-GitHub-Login: wrbbz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey!
Thank you for the report
I'm not sure that it will be possible to use `make` for the whole build process due to the dependency management in nix (unless, they are vendored). However, I think, we can update `go build` args according to the ones in Makefile
Another issue is to properly define a version of the missed `json` file (as it should be calculated in runtime according to the version of one of the dependencies)

Nevertheless, I'll try to take a look on that
