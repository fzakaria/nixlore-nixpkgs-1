From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chiaki4deck: 1.4.0 -> 1.4.1
Date: Tue, 07 Nov 2023 16:01:00 +0000
Message-ID: <261945.r1718089186@nixpkgs.nixlore.dev>
In-Reply-To: <261945@nixpkgs.nixlore.dev>
References: <261945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261945#pullrequestreview-1718089186
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

# Reviewed points

Result of `nixpkgs-review pr 261945` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- chiaki4deck

- [X] package name fits guidelines
- [X] package version fits guidelines
- [X] package build on x86_64-linux
- [X] executables tested on x86_64-linux

  	Output of `chiaki-cli --help`:
Usage: chiaki-cli [OPTION...] <cmd> [CMD-ARGS...]
	CLI for Chiaki (PlayStation Remote Play Client)

	-v, --verbose              Verbose Logging
	-?, --help                 Give this help list
		--usage                Give a short usage message

	Supported commands are:
	discover    Discover Consoles.
	wakeup      Send Wakeup Packet.

  	Output of `chiaki --help`:
Usage: ./results/chiaki4deck/bin/chiaki [options] command nickname host

	Options:
	-h, --help               Displays help on commandline options.
	--help-all               Displays help including Qt specific options.
	--registkey <registkey>
	--morning <morning>
	--fullscreen             Start window in fullscreen mode [maintains aspect
							ratio, adds black bars to fill unsused parts of
							screen if applicable] (only for use with stream
							command).
	--dualsense              Enable DualSense haptics and adaptive triggers (PS5
							and DualSense connected via USB only).
	--zoom                   Start window in fullscreen zoomed in to fit screen
							[maintains aspect ratio, cutting off edges of image
							to fill screen] (only for use with stream command)
	--stretch                Start window in fullscreen stretched to fit screen
							[distorts aspect ratio to fill screen] (only for use
							with stream command).
	--passcode <passcode>    Automatically send your PlayStation login passcode
							(only affects users with a login passcode set on
							their PlayStation console).

	Arguments:
	command                  stream, list, discover, wakeup
	nickname                 Needed for stream command to get credentials for
							connecting. Use 'list' to get the nickname.
	host                     Address to connect to (when using the stream
							command).

- [ ] all depending packages build

Reviewed-by: onemoresuza <onemoresuza@users.noreply.github.com>
