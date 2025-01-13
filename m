From: "ckgxrg-salt" <ckgxrg-salt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OVMF on Xen cannot boot
Date: Mon, 13 Jan 2025 14:45:32 +0000
Message-ID: <373469.c2587299206@nixpkgs.nixlore.dev>
In-Reply-To: <373469@nixpkgs.nixlore.dev>
References: <373469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373469#issuecomment-2587299206
X-GitHub-Login: ckgxrg-salt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `virtualisation.xen.trace` is enabled, right? If you have the resources to build OVMF and Xen, I'd recommend making a Nixpkgs overlay where OVMF is replaced with a custom OVMF built with the `-D DEBUG_ON_SERIAL_PORT` flag. We can then extract the logs from the serial interface.

@SigmaSquadron 

I enabled `virtualisation.xen.trace and debug`, and custom OVMF is built.
So how should I get the extra logs?

It's my first time doing so...hmm
