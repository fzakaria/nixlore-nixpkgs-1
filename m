From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.gina-vim: rename plugin to fix alias
Date: Thu, 12 Sep 2024 11:35:08 +0000
Message-ID: <341309.c2346047568@nixpkgs.nixlore.dev>
In-Reply-To: <341309@nixpkgs.nixlore.dev>
References: <341309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341309#issuecomment-2346047568
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, update script doesn't remove packages. It also doesn't check if repository archived. All it does is resolves redirects, and adds a notice about rename to `deprecated.json`

The reported error must come from another source (e.g. there is also an alias in `aliases.nix`
