From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vimPlugins.gitsigns-nvim: missing `plugin` directory
Date: Mon, 19 May 2025 12:41:40 +0000
Message-ID: <407318.c2890869232@nixpkgs.nixlore.dev>
In-Reply-To: <407318@nixpkgs.nixlore.dev>
References: <407318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407318#issuecomment-2890869232
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like an issue in the generated rockspec (it's missing `plugin` in the `build.copy_directories` list).
Will have to be fixed in the gitsigns.nvim workflow (bumping the luarocks-tag-release action should be enough).
I'll look into it after work today. Ping me if I forget 😄
