From: "boomshroom" <boomshroom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/limine: init module
Date: Tue, 04 Mar 2025 18:31:48 +0000
Message-ID: <386368.c2698550207@nixpkgs.nixlore.dev>
In-Reply-To: <386368@nixpkgs.nixlore.dev>
References: <386368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386368#issuecomment-2698550207
X-GitHub-Login: boomshroom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aside from the comment I just left, probably the last main feature I'd want that would be hard to stimulate on the Nix side would be specifying the wallpaper and font, which don't just need to be copied to the boot partition, but would also need to have their paths converted to the Limine format, complete with blake2b hash if specified as required. Thankfully these two files seem to be the only ones other than the config and the actual kernels/initrds that Limine wants to know the hash of.
