From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "vimPlugins.lualine-nvim: add nvim-web-devicons dependency"
Date: Thu, 29 Aug 2024 13:58:40 +0000
Message-ID: <338164.c2317746835@nixpkgs.nixlore.dev>
In-Reply-To: <338164@nixpkgs.nixlore.dev>
References: <338164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338164#issuecomment-2317746835
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Plugin also has a config option to disable icons btw... 
```lua
require('lualine').setup {
  options = {
    icons_enabled = true
```

and the default is to enable them so it almost feels more against the plugin concept to prevent everyone from being able to use the default configuration for something that is an explicit opt out behavior...
