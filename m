From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/telegraf: Missing path for `smartctl` (from the `smartmontools` package)
Date: Sun, 26 Nov 2023 19:28:03 +0000
Message-ID: <270225.c1826875498@nixpkgs.nixlore.dev>
In-Reply-To: <270225@nixpkgs.nixlore.dev>
References: <270225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270225#issuecomment-1826875498
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The same trick wouldn't not be very useful because smartctl needs extended capabilities: https://github.com/nix-community/srvos/pull/303
