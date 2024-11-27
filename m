From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] signal-desktop: add apple emojis
Date: Wed, 27 Nov 2024 07:10:40 +0000
Message-ID: <345265.c2503072853@nixpkgs.nixlore.dev>
In-Reply-To: <345265@nixpkgs.nixlore.dev>
References: <345265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345265#issuecomment-2503072853
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recapping the changes so far. `signal-desktop-apple-emoji` is a stub package introduced solely to get `nix-update` to automatically update `signal-desktop-apple-emoji.nix` and `signal-desktop-aarch64-apple-emoji.nix`.

The diff on `signal-desktop/generic.nix` is visually larger than I'd like thanks to `nixfmt`, but it should be the same.

Overriding the dependencies of `signal-desktop` is still awkward (impossible?) thanks to the indirection but that is orthogonal to this PR; this PR only introduces a new argument `withUnfree` to an indirection that already exists.
