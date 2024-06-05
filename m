From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-window-picker: init at 2023-12-17
Date: Wed, 05 Jun 2024 07:02:05 +0000
Message-ID: <317364.c2149030983@nixpkgs.nixlore.dev>
In-Reply-To: <317364@nixpkgs.nixlore.dev>
References: <317364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317364#issuecomment-2149030983
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for trying to contribute, but `nvim-window-picker` is already in nixpkgs.

https://github.com/NixOS/nixpkgs/blob/6ffc314bd9423ac28f58502889b075bfce71a5c2/pkgs/applications/editors/vim/plugins/vim-plugin-names#L720

I assume you created this PR because you can't use it in your config, in that case update your nixpkgs and `vimPlugins.nvim-window-picker` should be available :)
