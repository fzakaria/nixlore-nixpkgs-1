From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins: update on 2025-01-19
Date: Sun, 19 Jan 2025 21:42:14 +0000
Message-ID: <375142.c2601032322@nixpkgs.nixlore.dev>
In-Reply-To: <375142@nixpkgs.nixlore.dev>
References: <375142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375142#issuecomment-2601032322
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `vimPlugins.snacks-nvim` fails with:
> 
> ```
> Attempting to require module: snacks.picker.util.db
> Error detected while processing pre-vimrc command line:
> E5108: Error executing lua ...gin-snacks.nvim-2025-01-19/lua/snacks/picker/util/db.lua:22: libsqlite3.so: cannot open shared object file: No such file or directory
> stack traceback:
>         [C]: in function 'load'
>         ...gin-snacks.nvim-2025-01-19/lua/snacks/picker/util/db.lua:22: in main chunk
>         [C]: in function 'require'
>         [string ":lua"]:1: in main chunk
> Entering Ex mode.  Type "visual" to go to Normal mode.
> :Failed to require module: snacks.picker.util.db
> ```

Taking a look. Actually, I remember sqlite being mentioned a few days ago, but forgot. Weird that it's only doing it on linux.
