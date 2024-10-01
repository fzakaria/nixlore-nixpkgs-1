From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waybar: libcava 0.10.2 -> 0.10.3
Date: Tue, 01 Oct 2024 22:48:17 +0000
Message-ID: <345774.c2387217791@nixpkgs.nixlore.dev>
In-Reply-To: <345774@nixpkgs.nixlore.dev>
References: <345774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345774#issuecomment-2387217791
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> run `nix-shell`

This is the important part! There's a `shell.nix` in the Nixpkgs root directory that gives you the correct `nixfmt` version. Notably even `pkgs.nixfmt-rfc-style` might not be the right version.
