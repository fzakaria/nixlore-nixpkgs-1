From: "danielbarter" <danielbarter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] resholve: 0.9.1 -> 0.10.2, ongoing cross fixes
Date: Sat, 30 Mar 2024 04:06:24 +0000
Message-ID: <298515.r1969761957@nixpkgs.nixlore.dev>
In-Reply-To: <298515@nixpkgs.nixlore.dev>
References: <298515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298515#pullrequestreview-1969761957
X-GitHub-Login: danielbarter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Can't really comment on the resholve related details, but can confirm that both `xdg-utils` and `lesspipe` cross compiling (at least for aarch64) are fixed by this.

More generally, i think the resholve approach to improving the reliability of shell script packaging makes sense, but I am a little suspicious about the oil dependency. It is a fairly large project, with a vendored python 2 dependency (which is compiled to C++?!). If this is going to become the standard way for patching shell scripts in nixpkgs, it would be good to know that oil has a long term plan towards becoming, more boring?

Reviewed-by: danielbarter <danielbarter@users.noreply.github.com>
