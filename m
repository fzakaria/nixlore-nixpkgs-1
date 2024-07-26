From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gptscript: can't run github.com/gptscript-ai/cli-demo: exit status 127: Could not start dynamically linked executable: /home/bbigras/.cache/gptscript/repos/runtimes/python/e70912682cd3fb7144fa24b326ab2a02c02e9dcd407baecb24d7608303a14e92.download/python/bin/python3
Date: Fri, 26 Jul 2024 12:30:41 +0000
Message-ID: <329824.c2252664399@nixpkgs.nixlore.dev>
In-Reply-To: <329824@nixpkgs.nixlore.dev>
References: <329824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329824#issuecomment-2252664399
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the function that downloads Python: https://github.com/gptscript-ai/gptscript/blob/faaee6535fcc95b0770b415bed0db929a7833f1c/pkg/repos/runtimes/python/python.go#L193
It doesn't seem easy to patch it.
