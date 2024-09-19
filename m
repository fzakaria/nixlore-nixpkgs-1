From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.gx-nvim: init at 2024-08-06
Date: Thu, 19 Sep 2024 08:20:05 +0000
Message-ID: <341240.r2314767512@nixpkgs.nixlore.dev>
In-Reply-To: <341240@nixpkgs.nixlore.dev>
References: <341240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341240#pullrequestreview-2314767512
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This plugin depends on `xdg-utils`, it is probably a good idea to patch it like here:
https://github.com/NixOS/nixpkgs/blob/3745f505bd20f65c2d71c345c919ef0fb83e1201/pkgs/applications/editors/vim/plugins/overrides.nix#L1489-L1495

Also, please squash all commits into one
