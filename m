From: "abhisheksingh0x558" <abhisheksingh0x558@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-scissors: init at 2024-10-30
Date: Fri, 01 Nov 2024 14:12:58 +0000
Message-ID: <352245.c2451942125@nixpkgs.nixlore.dev>
In-Reply-To: <352245@nixpkgs.nixlore.dev>
References: <352245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352245#issuecomment-2451942125
X-GitHub-Login: abhisheksingh0x558
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> README says that it depends on telescope. Could you start by adding an `nvimRequireCheck` in `overrides.nix` ? If `telescope-nvim` is really needed, then add it to the `dependencies`.

I have added the check. Can you please run `nixpkgs-review`
