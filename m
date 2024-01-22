From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.openai: 1.7.1 -> 1.9.0
Date: Mon, 22 Jan 2024 18:40:23 +0000
Message-ID: <281620.c1904589276@nixpkgs.nixlore.dev>
In-Reply-To: <281620@nixpkgs.nixlore.dev>
References: <281620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281620#issuecomment-1904589276
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 281620` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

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
