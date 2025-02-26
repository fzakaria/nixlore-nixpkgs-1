From: "josh" <josh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.llm-*: add tests
Date: Wed, 26 Feb 2025 02:45:11 +0000
Message-ID: <385116.c2683755963@nixpkgs.nixlore.dev>
In-Reply-To: <385116@nixpkgs.nixlore.dev>
References: <385116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385116#issuecomment-2683755963
X-GitHub-Login: josh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You mean testing to see if the plugins for `llm` are available?

I was thinking for the other packages for `llm-ollama`, `llm-gguf`, `llm-cmd` that are already in nixpkgs. Should I go ahead and commit these on this branch? Separate commits or is one commit preferred?

A number of other `llm-` plugins don't really have a good pytest suite, so I was thinking just the bare minimum to prove that the plugins load up correctly when llm imports them would be nice.
