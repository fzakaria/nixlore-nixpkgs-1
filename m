From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpris-scrobbler: 0.5.2 -> 0.5.3
Date: Mon, 06 May 2024 04:18:26 +0000
Message-ID: <309399.r2039959433@nixpkgs.nixlore.dev>
In-Reply-To: <309399@nixpkgs.nixlore.dev>
References: <309399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309399#pullrequestreview-2039959433
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] builds on NixOS unstable
```
[nix-shell:~/.cache/nixpkgs-review/pr-309399]$ ./results/mpris-scrobbler/bin/mpris-scrobbler --help
MPRIS scrobbler daemon, version 0.5.3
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

[nix-shell:~/.cache/nixpkgs-review/pr-309399]$ ./results/mpris-scrobbler/bin/mpris-scrobbler -vvv
DEBUG   main::loading_config: ok
DEBUG   main::loading_credentials: ok
DEBUG   events::add_event:queue: skipping, track is invalid
DEBUG   events::add_event:queue: skipping, track is invalid
INFO    main::signal_received: SIGINT
```
- [x] binaries work in so far that `--help` section is output and credentials are loaded

Reviewed-by: Emantor <Emantor@users.noreply.github.com>
