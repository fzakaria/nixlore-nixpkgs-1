From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vimPlugins.nvim-java: init at 2024-12-24
Date: Sat, 04 Jan 2025 17:52:52 +0000
Message-ID: <370865.c2571368006@nixpkgs.nixlore.dev>
In-Reply-To: <370865@nixpkgs.nixlore.dev>
References: <370865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370865#issuecomment-2571368006
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> E5113: Error while calling lua chunk: ...mplugin-nvim-java-2024-12-24/lua/java/handlers/error.lua:1: module 'java-core.utils.notify' not found
> ```

https://github.com/nvim-java/nvim-java/blob/e8e84413ca03e7d0541921e795b2e6bf8801f186/lazy.lua#L3-L11

Looks like they have a few lua plugins that make up the nvim-java system.
