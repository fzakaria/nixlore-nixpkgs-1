From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/activation, switch-to-configuration-ng, doc: improve NIXOS_LUSTRATE installation experience
Date: Sat, 30 Nov 2024 02:34:30 +0000
Message-ID: <349049.c2508796077@nixpkgs.nixlore.dev>
In-Reply-To: <349049@nixpkgs.nixlore.dev>
References: <349049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349049#issuecomment-2508796077
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed `switch-to-configuration-ng`. I don't know rust, but it turned out to be just as trivial a change as for the perl version.

I can now say I've tested these instructions in practice (on both BIOS and UEFI installs of debian 12), and they work.
