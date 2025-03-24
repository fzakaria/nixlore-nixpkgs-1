From: "DiogoDoreto" <DiogoDoreto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aider-chat: 0.75.2 -> 0.78.0 (#391904)
Date: Mon, 24 Mar 2025 20:10:03 +0000
Message-ID: <392336.c2749276009@nixpkgs.nixlore.dev>
In-Reply-To: <392336@nixpkgs.nixlore.dev>
References: <392336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392336#issuecomment-2749276009
X-GitHub-Login: DiogoDoreto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada, here's the error I get:

```
error: builder for '/nix/store/hsaf5zn52c5rbnxvncsp2fdwzva91yaz-python3.12-aider-chat-0.78.0.drv' failed with exit code 1;
       last 25 log lines:
       > adding 'aider/website/docs/usage/tutorials.md'
       > adding 'aider/website/docs/usage/voice.md'
       > adding 'aider/website/docs/usage/watch.md'
       > adding 'aider/website/share/index.md'
       > adding 'aider_chat-0.78.0.dist-info/LICENSE.txt'
       > adding 'aider_chat-0.78.0.dist-info/METADATA'
       > adding 'aider_chat-0.78.0.dist-info/WHEEL'
       > adding 'aider_chat-0.78.0.dist-info/entry_points.txt'
       > adding 'aider_chat-0.78.0.dist-info/top_level.txt'
       > adding 'aider_chat-0.78.0.dist-info/RECORD'
       > removing build/bdist.linux-x86_64/wheel
       > Successfully built aider_chat-0.78.0-py3-none-any.whl
       > Finished creating a wheel...
       > /build/source/dist /build/source
       > Unpacking to: unpacked/aider_chat-0.78.0...OK
       > Repacking wheel as ./aider_chat-0.78.0-py3-none-any.whl...OK
       > /build/source
       > Finished executing pypaBuildPhase
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for aider_chat-0.78.0-py3-none-any.whl
       >   - tree-sitter-c-sharp not installed
       >   - tree-sitter-embedded-template not installed
       >   - tree-sitter-language-pack not installed
       >   - tree-sitter-yaml not installed
```
