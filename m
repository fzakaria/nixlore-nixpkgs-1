From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wrapNeovimUnstable: do not generate empty init.vim file
Date: Sun, 04 May 2025 18:50:35 +0000
Message-ID: <404061.c2849364324@nixpkgs.nixlore.dev>
In-Reply-To: <404061@nixpkgs.nixlore.dev>
References: <404061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404061#issuecomment-2849364324
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

could you check if it's taken into account in the neovim tests  at  pkgs/applications/editors/neovim/tests/default.nix. `nix-build -A neovim.tests`. Could be tested in any target that doesn't create an init.vim file, for instance nvim_with_ftplugin.

NB: sry for closure, I hit the wrong shortcut
