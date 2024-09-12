From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.gina-vim: rename plugin to fix alias
Date: Thu, 12 Sep 2024 11:52:39 +0000
Message-ID: <341309.c2346080859@nixpkgs.nixlore.dev>
In-Reply-To: <341309@nixpkgs.nixlore.dev>
References: <341309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341309#issuecomment-2346080859
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh, update script doesn't remove packages. It also doesn't check if repository archived. All it does is resolves redirects, and adds a notice about rename to `deprecated.json`
> 
> The reported error must come from another source (e.g. there is also an alias in `aliases.nix`

The plugin that was in the package set was `gina-vim`, but the alias was saying that this was the old name was `vim-gina` (which didn't exist).

I have simply ran the update script and propose that we merge this.
