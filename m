From: "tbaumann" <tbaumann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rambox package broken
Date: Sun, 28 Apr 2024 19:13:52 +0000
Message-ID: <307545.c2081607976@nixpkgs.nixlore.dev>
In-Reply-To: <307545@nixpkgs.nixlore.dev>
References: <307545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307545#issuecomment-2081607976
X-GitHub-Login: tbaumann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I confused myself. It's not ambiguous. Just broken in the last generation of the derivative.
https://github.com/NixOS/nixpkgs/blob/c5e4e2b2651d0e3bf28c26a44f640436688345bd/pkgs/applications/networking/instant-messengers/rambox/default.nix#L29 forces the symlink.
