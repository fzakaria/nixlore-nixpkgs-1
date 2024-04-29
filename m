From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpris-scrobbler: 0.5.0 -> 0.5.2
Date: Mon, 29 Apr 2024 05:50:06 +0000
Message-ID: <307565.r2027604609@nixpkgs.nixlore.dev>
In-Reply-To: <307565@nixpkgs.nixlore.dev>
References: <307565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307565#pullrequestreview-2027604609
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] builds on NixOS unstable
```
[nix-shell:~/.cache/nixpkgs-review/pr-307565]$ ./results/mpris-scrobbler/bin/mpris-scrobbler --help
MPRIS scrobbler daemon, version 0.5.2
Usage:
  mpris-scrobbler		Start daemon
Options:
	--help			Display this help.
	-h
	--quiet			Do not output debugging messages.
	-q
	--verbose[=1-3]		Increase output verbosity to level:
	-v			1 - Info messages.
	-vv			2 - Debug messages.
	-vvv			3 - Tracing messages.
```
- [x] binaries work in so far that `--help` section is output

Reviewed-by: Emantor <Emantor@users.noreply.github.com>
