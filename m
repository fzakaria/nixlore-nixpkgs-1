From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunarvim: init at 1.3.0
Date: Sun, 05 Nov 2023 23:36:35 +0000
Message-ID: <261103.c1793883326@nixpkgs.nixlore.dev>
In-Reply-To: <261103@nixpkgs.nixlore.dev>
References: <261103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261103#issuecomment-1793883326
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> not sure if is needed, but I had to add gnumake to my pkgs bc is a dependency of nvim-telescope/telescope-fzf-native.nvim, which I believe to be a core package for lunarvim features, maybe worth to add it. Thanks again 💚

Instead of adding gnumake, would it make sense to include the nix plugin telescope-fzf-native.nvim in the neovim wrapper instead ? depend on if lunarvim wants to control the version of the plugin.
