From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.aider-nvim: init at 2023-10-22
Date: Wed, 18 Sep 2024 08:59:50 +0000
Message-ID: <340370.r2312065075@nixpkgs.nixlore.dev>
In-Reply-To: <340370@nixpkgs.nixlore.dev>
References: <340370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340370#pullrequestreview-2312065075
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This plugin depends on `aider-chat`, it is probably a good idea to patch it like here:
https://github.com/NixOS/nixpkgs/blob/3745f505bd20f65c2d71c345c919ef0fb83e1201/pkgs/applications/editors/vim/plugins/overrides.nix#L1489-L1495
Lines, where `aider-chat` is used:

https://github.com/joshuavial/aider.nvim/blob/74a01227271d0ea211f2edafa82028b22d4c2022/lua/helpers.lua#L66
