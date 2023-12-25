From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] extest: init at 1.0.2
Date: Mon, 25 Dec 2023 19:27:37 +0000
Message-ID: <269881.c1869093965@nixpkgs.nixlore.dev>
In-Reply-To: <269881@nixpkgs.nixlore.dev>
References: <269881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269881#issuecomment-1869093965
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested with module on Steam Deck, works fine to let me use trackpad for mouse in Plasma/Wayland with Steam running.
Only comment is may want to move to the `by-name` pattern as [is now preferred](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md) instead of using `all-packages.nix`.
