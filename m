From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ravedude: add darwin support
Date: Tue, 23 Dec 2025 00:06:16 +0000
Message-ID: <341988.c3684594399@nixpkgs.nixlore.dev>
In-Reply-To: <341988@nixpkgs.nixlore.dev>
References: <341988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341988#issuecomment-3684594399
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closed in https://github.com/NixOS/nixpkgs/pull/472986.

I didn't need to include the iokit stuff -- it seems to build and run fine (using usbasp as my programmer). @ThoFrank can you recall what prompted you to link iokit?

I don't see it being explicitly part of upstream's flake either: https://github.com/Rahix/avr-hal/blob/ff4909c00ceee76d60f8bd7cc95bc0f3e2ab673f/ravedude/flake.nix
