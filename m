From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kakoune: restore the ability to find ambient programs
Date: Mon, 12 Aug 2024 22:21:52 +0000
Message-ID: <333642.c2285001231@nixpkgs.nixlore.dev>
In-Reply-To: <333642@nixpkgs.nixlore.dev>
References: <333642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333642#issuecomment-2285001231
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Binary executables used by a program that nonetheless shouldn’t be in `$PATH` should go in `libexec/…`, not `share/…/bin`. It doesn’t matter very much for Nix, just FHS pedantry on my part.
