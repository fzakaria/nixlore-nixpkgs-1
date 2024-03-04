From: "liketechnik" <liketechnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tuxedo-drivers: init at 4.6.1
Date: Mon, 04 Mar 2024 15:10:55 +0000
Message-ID: <293017.c1976806253@nixpkgs.nixlore.dev>
In-Reply-To: <293017@nixpkgs.nixlore.dev>
References: <293017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293017#issuecomment-1976806253
X-GitHub-Login: liketechnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> to properly also integrate the tuxedo control center

This is probably still difficult to do, due to:
- TCC is still using [EOL Electron](https://github.com/tuxedocomputers/tuxedo-control-center/issues/148) (and even the versions [they plan updating to](https://github.com/tuxedocomputers/tuxedo-control-center/issues/148#issuecomment-1967876308) are [already eol](https://endoflife.date/electron))
- TCC's NPM lockfiles don't work with more recent Node versions (see https://github.com/liketechnik/tuxedo-nixos/blob/master/nix/tuxedo-control-center/README.md for my workaround)

---

I'm currently rebuilding my config using tuxedo-drivers instead of tuxedo-keyboard and come back here when I got results.
