From: "max06" <max06@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/installer: Allow setting a password on cmdline for pxe boot
Date: Thu, 28 Nov 2024 12:53:31 +0000
Message-ID: <358722.c2506055592@nixpkgs.nixlore.dev>
In-Reply-To: <358722@nixpkgs.nixlore.dev>
References: <358722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358722#issuecomment-2506055592
X-GitHub-Login: max06
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 I fixed the missing kernel parameters and added the `live.nixos.passwordHash`-Option as well for testing. I also replaced the first implementation with `sed` by `usermod`, less issues with characters in the password hash.

Please review and merge, if there's nothing else to do here.
Thanks alot!
