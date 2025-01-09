From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us on nix-os unstable won't launch and maxes out system memory usage
Date: Thu, 09 Jan 2025 22:24:51 +0000
Message-ID: <371488.c2581359187@nixpkgs.nixlore.dev>
In-Reply-To: <371488@nixpkgs.nixlore.dev>
References: <371488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371488#issuecomment-2581359187
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue here, it starts eating up memory, processes get killed by earlyoom/systemd-oomd and I end up back in Greeter.

This is on wayland, sway, nixos-unstable.

I'll pin Zoom to nixos-24.11, as it seems to have been giving trouble each minor upgrade.
