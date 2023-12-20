From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sqitchPg does not work on NixOS 23.11
Date: Wed, 20 Dec 2023 18:17:26 +0000
Message-ID: <275647.c1864925758@nixpkgs.nixlore.dev>
In-Reply-To: <275647@nixpkgs.nixlore.dev>
References: <275647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275647#issuecomment-1864925758
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've checked the `bij7i7q4bwy5jr0a5kyb85hq9awnj8gv` derivation on cache.nixos.org, and cannot find any signs of incorrect shebangs there either.

Could you run `strace -f sqitch --version` by any chance and attach the output?
