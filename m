From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.kdl-vim: init at 2023-02-20
Date: Wed, 16 Oct 2024 17:30:13 +0000
Message-ID: <349031.c2417471526@nixpkgs.nixlore.dev>
In-Reply-To: <349031@nixpkgs.nixlore.dev>
References: <349031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349031#issuecomment-2417471526
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, adding a single plugin is not pleasant at the moment. If you want to skip updating all the vim plugins, you can temporarily delete the other plugins from `vim-plugin-names`, run the update script with `-n` flag for no commit, then restore all the deleted plugins in `generated.nix`.

It will be better after https://github.com/NixOS/nixpkgs/pull/336137.
