From: "binarious" <binarious@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nodePackages.pnpm: 8.15.5 -> 9.1.0
Date: Wed, 08 May 2024 21:32:24 +0000
Message-ID: <305026.c2101516141@nixpkgs.nixlore.dev>
In-Reply-To: <305026@nixpkgs.nixlore.dev>
References: <305026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305026#issuecomment-2101516141
X-GitHub-Login: binarious
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kolaente Thanks for letting us know. `--ignore-scripts` should already skip `postinstall` and thus the downloads, shouldn't it?

@Scrumplex
Tried again with a fresh store and updated hashes:
Result of `nixpkgs-review pr 305026` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages built:

- geph.gui
- kiwitalk
- pot
- surrealist
- vesktop
- vikunja
- youtube-music
