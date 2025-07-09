From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpulsar: 3.7.1 -> 3.7.2
Date: Wed, 09 Jul 2025 10:31:47 +0000
Message-ID: <423134.c3052112667@nixpkgs.nixlore.dev>
In-Reply-To: <423134@nixpkgs.nixlore.dev>
References: <423134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423134#issuecomment-3052112667
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`vimPlugins.vectorcode-nvim` is broken on master.
```
error: builder for '/nix/store/9brc4hkb564fnxxa3yh2cnqrcrwys62f-vectorcode-0.7.4.drv' failed with exit code 1;
       last 25 log lines:
       >  - Adding src/vectorcode/main.py -> vectorcode/main.py
       >  - Adding src/vectorcode/mcp_main.py -> vectorcode/mcp_main.py
       >  - Adding src/vectorcode/subcommands/__init__.py -> vectorcode/subcommands/__init__.py
       >  - Adding src/vectorcode/subcommands/check.py -> vectorcode/subcommands/check.py
       >  - Adding src/vectorcode/subcommands/chunks.py -> vectorcode/subcommands/chunks.py
       >  - Adding src/vectorcode/subcommands/clean.py -> vectorcode/subcommands/clean.py
       >  - Adding src/vectorcode/subcommands/drop.py -> vectorcode/subcommands/drop.py
       >  - Adding src/vectorcode/subcommands/init.py -> vectorcode/subcommands/init.py
       >  - Adding src/vectorcode/subcommands/ls.py -> vectorcode/subcommands/ls.py
       >  - Adding src/vectorcode/subcommands/prompt.py -> vectorcode/subcommands/prompt.py
       >  - Adding src/vectorcode/subcommands/query/__init__.py -> vectorcode/subcommands/query/__init__.py
       >  - Adding src/vectorcode/subcommands/query/reranker/__init__.py -> vectorcode/subcommands/query/reranker/__init__.py
       >  - Adding src/vectorcode/subcommands/query/reranker/base.py -> vectorcode/subcommands/query/reranker/base.py
       >  - Adding src/vectorcode/subcommands/query/reranker/cross_encoder.py -> vectorcode/subcommands/query/reranker/cross_encoder.py
       >  - Adding src/vectorcode/subcommands/query/reranker/naive.py -> vectorcode/subcommands/query/reranker/naive.py
       >  - Adding src/vectorcode/subcommands/update.py -> vectorcode/subcommands/update.py
       >  - Adding src/vectorcode/subcommands/vectorise.py -> vectorcode/subcommands/vectorise.py
       >  - Adding vectorcode-0.7.4.dist-info/RECORD -> vectorcode-0.7.4.dist-info/RECORD
       > Successfully built vectorcode-0.7.4-py3-none-any.whl
       > Finished creating a wheel...
       > Finished executing pypaBuildPhase
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for vectorcode-0.7.4-py3-none-any.whl
       >   - posthog<6.0.0 not satisfied by version 6.0.2
       For full logs, run:
         nix log /nix/store/9brc4hkb564fnxxa3yh2cnqrcrwys62f-vectorcode-0.7.4.drv
```
