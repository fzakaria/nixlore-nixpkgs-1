From: "miallo" <miallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: system.autoUpgrade relies on deprecated functionality for flakes
Date: Tue, 22 Oct 2024 14:27:33 +0000
Message-ID: <349734.c2429444831@nixpkgs.nixlore.dev>
In-Reply-To: <349734@nixpkgs.nixlore.dev>
References: <349734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349734#issuecomment-2429444831
X-GitHub-Login: miallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only marginally (but a bit) related: the man-page for nixos-rebuild still refers to the option `--update-input`:
https://github.com/NixOS/nixpkgs/blob/deb5e0e4ebb067986f6da49aeb6265e395379b3b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.8#L31
https://github.com/NixOS/nixpkgs/blob/deb5e0e4ebb067986f6da49aeb6265e395379b3b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.8#L463
