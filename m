From: "gfsd3v" <gfsd3v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunarvim: init at 1.3.0
Date: Mon, 06 Nov 2023 05:26:44 +0000
Message-ID: <261103.c1794110935@nixpkgs.nixlore.dev>
In-Reply-To: <261103@nixpkgs.nixlore.dev>
References: <261103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261103#issuecomment-1794110935
X-GitHub-Login: gfsd3v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> Instead of adding gnumake, would it make sense to include the nix plugin telescope-fzf-native.nvim in the neovim wrapper instead ? depend on if lunarvim wants to control the version of the plugin.

afaik lunarvim doesn't have any type of version lock system for plugins, u are free to manage plugins version using Lazy, it has the risk of braking some lunarvim features depending on the update, but I believe that is expected
