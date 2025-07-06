From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: teams/stdenv: please consider adopting orphaned stdenv dependencies
Date: Sun, 06 Jul 2025 17:55:33 +0000
Message-ID: <416200.c3042306141@nixpkgs.nixlore.dev>
In-Reply-To: <416200@nixpkgs.nixlore.dev>
References: <416200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416200#issuecomment-3042306141
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ones that are in here because of GCC should probably be adopted by the GCC team. Make, Autotools, and `pkg-config` seem like they’d make sense for adoption. But I’m hesitant to make `stdenv` team a catch‐all like this; it doesn’t seem totally obvious to me that all of `gzip` should be in scope just because it’s in the closure. I think the question is whether there are likely to be concerns relating to these packages that *aren’t* tightly linked to their use in `stdenv`; is interactive use of Bash in scope for the team?
