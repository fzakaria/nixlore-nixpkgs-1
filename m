From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.scretch-nvim: init at 2024-10-20
Date: Mon, 21 Oct 2024 11:38:51 +0000
Message-ID: <349977.c2426428346@nixpkgs.nixlore.dev>
In-Reply-To: <349977@nixpkgs.nixlore.dev>
References: <349977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349977#issuecomment-2426428346
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like this plugin depends on `telescope-nvim`.
Could you try to add a test in `overrides.nix` (`nvimRequireCheck = "scretch";`) and see if it works without telescope.
Otherwise, add `dependencies = with self; [ telescope-nvim ];`.
