From: "samdoshi" <samdoshi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] igir: 2.11.0 -> 3.0.2, adding support for darwin
Date: Sun, 18 May 2025 15:03:46 +0000
Message-ID: <372184.c2889039841@nixpkgs.nixlore.dev>
In-Reply-To: <372184@nixpkgs.nixlore.dev>
References: <372184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372184#issuecomment-2889039841
X-GitHub-Login: samdoshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are there any updates on this PR? `igir` is now at version `3.4.2`.

From the `3.1.0` release notes:

> chdman no longer requires the separate, manual installation of SDL2 on macOS.
Binaries found on $PATH/%PATH% are now preferred over the bundled binaries, allowing for upgrades and working around different OS differences.

Which might help with packaging
