From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: add meta.mainProgram to (almost) all packages with a single binary
Date: Sat, 23 Mar 2024 15:55:40 +0000
Message-ID: <297084.c2016531811@nixpkgs.nixlore.dev>
In-Reply-To: <297084@nixpkgs.nixlore.dev>
References: <297084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297084#issuecomment-2016531811
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are some packages like the Python library [Amaranth](https://github.com/NixOS/nixpkgs/blob/f8e9996d4613d135413ab23cf96b0531648b45c3/pkgs/development/python-modules/amaranth/default.nix#L55) which have found a random utility script as the `meta.mainProgram` rather than what the package is about.

I don't object to this PR but I think it's worth being aware of.
