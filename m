From: "MerkuR-92" <MerkuR-92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Option request: LACT systemd service
Date: Mon, 14 Apr 2025 21:49:07 +0000
Message-ID: <317544.c2803105286@nixpkgs.nixlore.dev>
In-Reply-To: <317544@nixpkgs.nixlore.dev>
References: <317544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317544#issuecomment-2803105286
X-GitHub-Login: MerkuR-92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the package still hasn't been updated and version 0.6.0 is far behind the current 0.7.4 (including key features like support for Nvidia graphics), I think the best solution would be to create the service using the daemon directly from the Flatpak version (the one located at `/var/lib/flatpak/app/io.github.ilya_zlobintsev.LACT/current/*/files/bin/lact`). However, it seems this isn’t easy to do, and when using that path, the following error appears:

> NixOS cannot run dynamically linked executables intended for generic Linux environments out of the box. For more information, see: https://nix.dev/permalink/stub-ld

I believe this could be key to always having the most up-to-date version (from the official Flatpak).
