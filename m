From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.peskcolor-vim: remove
Date: Fri, 23 Aug 2024 05:49:13 +0000
Message-ID: <336589.c2306339182@nixpkgs.nixlore.dev>
In-Reply-To: <336589@nixpkgs.nixlore.dev>
References: <336589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336589#issuecomment-2306339182
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If repo moves, GitHub does a redirect and it gets automatically handled by the update script. This looks like someone's personal color scheme, so no users (hopefully) will depend on it.

By grepping `git log pkgs/applications/editors/vim/plugins`, it looks like only two plugins were moved to `overrides.nix` this way (bc791d55e06190169a023ebb9620f0c5a7790a48, 559dbaaaa5e18c83a9f26ded374e9c05d253ded8) and 2 more plugins were just dropped (1ee0d7545655, d87bfc99ceb9). I would rather drop this plugin completely, so doing that.
