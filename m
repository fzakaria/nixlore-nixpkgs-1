From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.blink-cmp: 0.5.0 -> 0.5.1
Date: Tue, 05 Nov 2024 05:30:31 +0000
Message-ID: <353703.c2456268995@nixpkgs.nixlore.dev>
In-Reply-To: <353703@nixpkgs.nixlore.dev>
References: <353703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353703#issuecomment-2456268995
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is there a way to quickly test this ? aka start neovim with `completopt` set to a function from blink ?

It appears the plugin uses a `setup` function, so I don't think a test with `completeopt` would work. 
I'm [planning on packaging this for luarocks](https://github.com/Saghen/blink.cmp/issues/217), so we could potentially add a simple test suite to the plugin itself.
