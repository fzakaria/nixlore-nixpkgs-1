From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.openai: 1.9.0 -> 1.10.0
Date: Thu, 25 Jan 2024 20:30:26 +0000
Message-ID: <283839.c1910951769@nixpkgs.nixlore.dev>
In-Reply-To: <283839@nixpkgs.nixlore.dev>
References: <283839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283839#issuecomment-1910951769
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 283839` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- chatgpt-retrieval-plugin
- chatgpt-retrieval-plugin.dist

  6 packages failed to build:

- checkov
- checkov.dist
- llm (python311Packages.llm)
- llm.dist (python311Packages.llm.dist)
- shell-genie
- shell-genie.dist

  13 packages built:

- chatblade
- chatblade.dist
- imaginer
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
