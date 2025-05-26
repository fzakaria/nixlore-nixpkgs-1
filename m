From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.gh-nvim: init at 2025-01-21
Date: Mon, 26 May 2025 21:11:28 +0000
Message-ID: <411200.r2869162125@nixpkgs.nixlore.dev>
In-Reply-To: <411200@nixpkgs.nixlore.dev>
References: <411200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411200#pullrequestreview-2869162125
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

question: Is there a reason this is in the non-generated plugin set? 
It looks like it doesn't need to be. 
You can declare dependencies in [overrides.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/vim/plugins/overrides.nix)
