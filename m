From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/hardened: some packages checks fail in nix build
Date: Mon, 04 Mar 2024 20:25:43 +0000
Message-ID: <287194.c1977394869@nixpkgs.nixlore.dev>
In-Reply-To: <287194@nixpkgs.nixlore.dev>
References: <287194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287194#issuecomment-1977394869
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@reidlabwastaken the RPI4 isn't fast by any means but it can still compile software.  `coreutils` isn't a very intensive build; takes about 6min on an x86 machine 1.6 times as fast as an RPI4.

Make sure you exclude staging commits by running a first-parent bisect; building the stdenv is certainly beyond what is reasonable for a RPI4.
