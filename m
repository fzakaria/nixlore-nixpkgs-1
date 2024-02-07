From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openai: 1.10.0 -> 1.11.1
Date: Wed, 07 Feb 2024 20:59:52 +0000
Message-ID: <286025.c1932882475@nixpkgs.nixlore.dev>
In-Reply-To: <286025@nixpkgs.nixlore.dev>
References: <286025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286025#issuecomment-1932882475
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 286025` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- chatgpt-retrieval-plugin
- chatgpt-retrieval-plugin.dist
- khoj
- khoj.dist

  6 packages failed to build:

- llm (python311Packages.llm)
- llm.dist (python311Packages.llm.dist)
- pentestgpt
- pentestgpt.dist
- shell-genie
- shell-genie.dist

  13 packages built:

- chatblade
- chatblade.dist
- checkov
- checkov.dist
- imaginer
- open-interpreter (python311Packages.open-interpreter)
- open-interpreter.dist (python311Packages.open-interpreter.dist)
- openai (python311Packages.openai)
- openai.dist (python311Packages.openai.dist)
- python311Packages.guidance
- python311Packages.guidance.dist
- python311Packages.litellm
- python311Packages.litellm.dist
