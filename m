From: "adminy" <adminy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: starting obsidian causing nvidia gpu process crash on wayland
Date: Tue, 08 Oct 2024 00:36:06 +0000
Message-ID: <346881.c2398301319@nixpkgs.nixlore.dev>
In-Reply-To: <346881@nixpkgs.nixlore.dev>
References: <346881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346881#issuecomment-2398301319
X-GitHub-Login: adminy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, `NIXOS_OZONE_WL = "1";` is what's causing the problems. Instead you need to wrap the binaries with ozone flags instead. Its a problem with electron apps specifically.
