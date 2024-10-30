From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-scissors: init at 2024-10-30
Date: Wed, 30 Oct 2024 08:25:36 +0000
Message-ID: <352245.c2446163909@nixpkgs.nixlore.dev>
In-Reply-To: <352245@nixpkgs.nixlore.dev>
References: <352245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352245#issuecomment-2446163909
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

README says that it depends on telescope.
Could you start by adding an `nvimRequireCheck` in `overrides.nix` ?
If `telescope-nvim` is really needed, then add it to the `dependencies`.
