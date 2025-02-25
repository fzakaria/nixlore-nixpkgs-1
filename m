From: "Rhys-T" <Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] noBrokenSymlinks: check for unreadable symlinks
Date: Tue, 25 Feb 2025 01:02:43 +0000
Message-ID: <380683.c2680084330@nixpkgs.nixlore.dev>
In-Reply-To: <380683@nixpkgs.nixlore.dev>
References: <380683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380683#issuecomment-2680084330
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm fairly new to working on the core of Nixpkgs like this, but that all sounds reasonable to me. Does it need to be renamed to be alphabetically first, or just moved to the top of `defaultNativeBuildInputs` and `pkgs/test/stdenv/hooks.nix`?
