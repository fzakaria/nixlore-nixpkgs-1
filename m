From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/installer: Allow setting a password on cmdline for pxe boot
Date: Sun, 24 Nov 2024 16:46:15 +0000
Message-ID: <358722.c2496102876@nixpkgs.nixlore.dev>
In-Reply-To: <358722@nixpkgs.nixlore.dev>
References: <358722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358722#issuecomment-2496102876
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be great if you could add the new parameter to `boot.kernelParams` here: https://github.com/NixOS/nixpkgs/blob/d4b1fcdbe64eedd4829db68b208ff0bf81e34b13/nixos/tests/boot.nix#L91

And than check `/etc/shadow` if it also contains the generated password.
