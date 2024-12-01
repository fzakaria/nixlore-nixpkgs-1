From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.remote-nvim-nvim: init at 2024-08-04
Date: Sun, 01 Dec 2024 00:37:41 +0000
Message-ID: <360621.c2509497282@nixpkgs.nixlore.dev>
In-Reply-To: <360621@nixpkgs.nixlore.dev>
References: <360621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360621#issuecomment-2509497282
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It fails on #352277 

```
Attempting to require module: repro
Error detected while processing pre-vimrc command line:
E5108: Error executing lua ./repro.lua:2: attempt to call a nil value
stack traceback:
        ./repro.lua:2: in main chunk
        [C]: in function 'require'
        [string ":lua"]:1: in main chunk
Entering Ex mode.  Type "visual" to go to Normal mode.
:Failed to require module: repro
```

I think, we can start to add `nvimSkipModule` for new plugins. Especially because #352277 already got 3 approvals and we should merge it
