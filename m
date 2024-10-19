From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.hunk-nvim: init at 2024-09-19
Date: Sat, 19 Oct 2024 14:33:14 +0000
Message-ID: <349260.c2423923414@nixpkgs.nixlore.dev>
In-Reply-To: <349260@nixpkgs.nixlore.dev>
References: <349260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349260#issuecomment-2423923414
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry I was a bit too quick to merge, I figured just now that this plugins depends on `nui.nvim`.

@azuwis could you open a follow-up PR and add a bit in `pkgs/applications/editors/vim/plugins/overrides.nix` so that `hunk-nvim` has `nui-nvim` it its dependencies? Feel free to tag me in the PR.
