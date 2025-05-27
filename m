From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome & nixos/gdm: migration out of x11
Date: Tue, 27 May 2025 17:07:04 +0000
Message-ID: <392804.rc2109731770@nixpkgs.nixlore.dev>
In-Reply-To: <392804.patch.0b504d027a80@nixpkgs.nixlore.dev>
References: <392804@nixpkgs.nixlore.dev> <392804.patch.0b504d027a80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392804#discussion_r2109731770
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/labeler.yml b/.github/labeler.yml

Searching some more with `rg -i '(x11|xserver).+gdm' --hidden`:

- https://github.com/NixOS/nixpkgs/blob/2df7d531fcf216dc387076f29b8f74779be3f52f/pkgs/by-name/gd/gdm/package.nix#L118
 This should probably be changed to just `gdm.nix` NixOS module so that we do not need to keep the path in sync.
- https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/development/option-declarations.section.md?plain=1#L236
 Probably okay.
