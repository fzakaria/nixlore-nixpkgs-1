From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] luaPackages, vimPlugins: update on 2024-09-24
Date: Mon, 23 Sep 2024 13:47:54 +0000
Message-ID: <343814.c2368323556@nixpkgs.nixlore.dev>
In-Reply-To: <343814@nixpkgs.nixlore.dev>
References: <343814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343814#issuecomment-2368323556
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

x86 darwin neotest error with test.
```bash
Fail    ||      integrated strategy stops the job
            ...kiz-lua5.1-nvim-nio-1.10.0-1/share/lua/5.1/nio/tests.lua:48: Test task failed with message:
            The coroutine failed with this message:
            .../source/tests/unit/client/strategies/integrated_spec.lua:45: Expected objects to not be equal.
            Passed in:
            (number) 0
            Did not expect:
            (number) 0
            stack traceback:
                [C]: in function 'error'
                ...y.nvim-scm-1-unstable-2024-09-17/lua/luassert/assert.lua:51: in function 'equal'
                .../source/tests/unit/client/strategies/integrated_spec.lua:45: in function <.../source/tests/unit/client/strategies/integrated_spec.lua:35>

            stack traceback:
                ...kiz-lua5.1-nvim-nio-1.10.0-1/share/lua/5.1/nio/tests.lua:48: in function <...kiz-lua5.1-nvim-nio-1.10.0-1/share/lua/5.1/nio/tests.lua:31>
```
