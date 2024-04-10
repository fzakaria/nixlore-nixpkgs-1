From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.neorg: init at 8.4.0-1
Date: Wed, 10 Apr 2024 13:57:10 +0000
Message-ID: <302442.c2047623507@nixpkgs.nixlore.dev>
In-Reply-To: <302442@nixpkgs.nixlore.dev>
References: <302442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302442#issuecomment-2047623507
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mrcjkb what do you recommand as a fix ? 
I checked the last release https://luarocks.org/modules/neorg/neorg with no change

@vhyrro is it a big job to support nio 1.9 ?

Note to myself when seeing this:
```
dependencies = { 'lua >= 5.1', 'nvim-nio ~> 1.7', 'lua-utils.nvim == 1.0.2', 'plenary.nvim == 0.1.4', 'nui.nvim == 0.3.0', 'pathlib.nvim ~> 2.2' } 
```
"oh no, it's haskell all again". Does it work well even with rocks.nvim when one plugin mandates `plenary.nvim == 0.1.4` and the other `plenary.nvim == 0.1.5` ? 
What's the `~> ` ? respect major version ? Might need to add support for those in luarocks-nix :o
