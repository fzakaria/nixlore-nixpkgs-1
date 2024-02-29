From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.openai: 1.13.2 -> 1.13.3
Date: Thu, 29 Feb 2024 20:52:55 +0000
Message-ID: <292233.c1971941294@nixpkgs.nixlore.dev>
In-Reply-To: <292233@nixpkgs.nixlore.dev>
References: <292233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292233#issuecomment-1971941294
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 292233` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  8 packages marked as broken and skipped:

- chatgpt-retrieval-plugin
- chatgpt-retrieval-plugin.dist
- khoj
- khoj.dist
- pentestgpt
- pentestgpt.dist
- python312Packages.guidance
- python312Packages.guidance.dist

  4 packages failed to build:

- python312Packages.litellm
- python312Packages.litellm.dist
- python312Packages.open-interpreter
- python312Packages.open-interpreter.dist

  19 packages built:

- chatblade
- chatblade.dist
- checkov
- checkov.dist
- imaginer
- llm (python311Packages.llm)
- llm.dist (python311Packages.llm.dist)
- open-interpreter (python311Packages.open-interpreter)
- open-interpreter.dist (python311Packages.open-interpreter.dist)
- openai (python311Packages.openai)
- openai.dist (python311Packages.openai.dist)
- python311Packages.guidance
- python311Packages.guidance.dist
- python311Packages.litellm
- python311Packages.litellm.dist
- python312Packages.openai
- python312Packages.openai.dist
- shell-genie
- shell-genie.dist
