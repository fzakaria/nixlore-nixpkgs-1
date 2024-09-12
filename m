From: "gorillamoe" <gorillamoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.kulala-nvim: init at 2024-09-30
Date: Thu, 12 Sep 2024 10:27:58 +0000
Message-ID: <332758.c2345870860@nixpkgs.nixlore.dev>
In-Reply-To: <332758@nixpkgs.nixlore.dev>
References: <332758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332758#issuecomment-2345870860
X-GitHub-Login: gorillamoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to change the replacement of curl when using the latest version. It's configurable via opts now.

https://github.com/mistweaverco/kulala.nvim/blob/f6bbeeff6f8eaa2dc9b09148b6e0746ced5951ca/lua/kulala/config/init.lua#L8
