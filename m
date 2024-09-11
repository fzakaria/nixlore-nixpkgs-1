From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Faster SquashFS decompression of Nix Store
Date: Wed, 11 Sep 2024 20:17:52 +0000
Message-ID: <341149.c2344624688@nixpkgs.nixlore.dev>
In-Reply-To: <341149@nixpkgs.nixlore.dev>
References: <341149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341149#issuecomment-2344624688
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure why `boot.uefiNetboot` for aarch64-linux timed out in ofborg but the uefiNetboot, uefiUsb, and biosCdrom tests pass locally for me so this should be good to go.

At some point it may be worth asking upstream Linux to add a Kconfig option to explicitly set the default value for the `threads` mount option.
