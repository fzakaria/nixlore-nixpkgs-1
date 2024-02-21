From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openai: 1.12.0 -> 1.13.2
Date: Wed, 21 Feb 2024 02:32:03 +0000
Message-ID: <290333.c1955759174@nixpkgs.nixlore.dev>
In-Reply-To: <290333@nixpkgs.nixlore.dev>
References: <290333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290333#issuecomment-1955759174
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 290333` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages marked as broken and skipped:

- chatgpt-retrieval-plugin
- chatgpt-retrieval-plugin.dist
- home-assistant-component-tests.openai_conversation
- python312Packages.litellm
- python312Packages.litellm.dist
- python312Packages.openai
- python312Packages.openai.dist

  2 packages failed to build:

- khoj
- khoj.dist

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
- pentestgpt
- pentestgpt.dist
- python311Packages.guidance
- python311Packages.guidance.dist
- python311Packages.litellm
- python311Packages.litellm.dist
- shell-genie
- shell-genie.dist
