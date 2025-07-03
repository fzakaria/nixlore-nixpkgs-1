From: "bdd" <bdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: _1password-gui-beta: adopt Wayland
Date: Thu, 03 Jul 2025 19:40:38 +0000
Message-ID: <422068.c3033412604@nixpkgs.nixlore.dev>
In-Reply-To: <422068@nixpkgs.nixlore.dev>
References: <422068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422068#issuecomment-3033412604
X-GitHub-Login: bdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to figure out a more comprehensive way to test this. In my personal setup, I've been using 1password with `--ozone-platform-hint=auto` for quite some time. Even before 8.11 beta, clipboard access has been working for me. Including copying from a Wayland app and pasting from an Xwayland one, and vice versa.

I'll put out a PR later today to enable this in unstable, and we'll go from there.

Some of the commented out things in linux.nix are either no longer relevant (like WaylandWindowDecorations enabled by default since Aug 2024) or `--enable-wayland-ime` requiring GTK 4 which 1Password doesn't link against.
