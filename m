From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.openai: 1.35.13 -> 1.35.14
Date: Tue, 16 Jul 2024 22:05:34 +0000
Message-ID: <327744.c2231901013@nixpkgs.nixlore.dev>
In-Reply-To: <327744@nixpkgs.nixlore.dev>
References: <327744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327744#issuecomment-2231901013
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 327744` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- chatgpt-retrieval-plugin
- chatgpt-retrieval-plugin.dist
- khoj
- khoj.dist

  10 packages failed to build:

- checkov
- checkov.dist
- open-interpreter (python312Packages.open-interpreter)
- open-interpreter.dist (python312Packages.open-interpreter.dist)
- python311Packages.llmx
- python311Packages.llmx.dist
- python311Packages.open-interpreter
- python311Packages.open-interpreter.dist
- python312Packages.llmx
- python312Packages.llmx.dist

  57 packages built:

- chatblade
- chatblade.dist
- imaginer
- llm (python312Packages.llm)
- llm.dist (python312Packages.llm.dist)
- open-webui
- open-webui.dist
- openai (python312Packages.openai)
- openai.dist (python312Packages.openai.dist)
- pentestgpt
- pentestgpt.dist
- python311Packages.guidance
- python311Packages.guidance.dist
- python311Packages.instructor
- python311Packages.instructor.dist
- python311Packages.langchain
- python311Packages.langchain-chroma
- python311Packages.langchain-chroma.dist
- python311Packages.langchain-community
- python311Packages.langchain-community.dist
- python311Packages.langchain-core
- python311Packages.langchain-core.dist
- python311Packages.langchain-text-splitters
- python311Packages.langchain-text-splitters.dist
- python311Packages.langchain.dist
- python311Packages.langsmith
- python311Packages.langsmith.dist
- python311Packages.litellm
- python311Packages.litellm.dist
- python311Packages.llm
- python311Packages.llm.dist
- python311Packages.openai
- python311Packages.openai.dist
- python312Packages.guidance
- python312Packages.guidance.dist
- python312Packages.instructor
- python312Packages.instructor.dist
- python312Packages.langchain
- python312Packages.langchain-chroma
- python312Packages.langchain-chroma.dist
- python312Packages.langchain-community
- python312Packages.langchain-community.dist
- python312Packages.langchain-core
- python312Packages.langchain-core.dist
- python312Packages.langchain-text-splitters
- python312Packages.langchain-text-splitters.dist
- python312Packages.langchain.dist
- python312Packages.langsmith
- python312Packages.langsmith.dist
- python312Packages.litellm
- python312Packages.litellm.dist
- shell-genie
- shell-genie.dist
- shell-gpt
- shell-gpt.dist
- sploitscan
- sploitscan.dist
