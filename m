From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.openai: 0.28.1 -> 1.3.4
Date: Mon, 06 Nov 2023 23:03:38 +0000
Message-ID: <265946.c1797001665@nixpkgs.nixlore.dev>
In-Reply-To: <265946@nixpkgs.nixlore.dev>
References: <265946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265946#issuecomment-1797001665
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 265946` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- chatgpt-retrieval-plugin
- chatgpt-retrieval-plugin.dist
- khoj
- khoj.dist

  10 packages failed to build:

- openai-full
- openai-full.dist
- pentestgpt
- pentestgpt.dist
- python310Packages.langchain
- python310Packages.langchain.dist
- python310Packages.minichain
- python310Packages.minichain.dist
- python311Packages.langchain
- python311Packages.langchain.dist

  21 packages built:

- chatblade
- chatblade.dist
- checkov
- checkov.dist
- imaginer
- open-interpreter
- open-interpreter.dist
- openai (python311Packages.openai)
- openai.dist (python311Packages.openai.dist)
- python310Packages.guidance
- python310Packages.guidance.dist
- python310Packages.litellm
- python310Packages.litellm.dist
- python310Packages.openai
- python310Packages.openai.dist
- python311Packages.guidance
- python311Packages.guidance.dist
- python311Packages.litellm
- python311Packages.litellm.dist
- shell-genie
- shell-genie.dist
