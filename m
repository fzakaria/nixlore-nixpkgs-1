From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openai: 1.6.0 -> 1.6.1
Date: Wed, 03 Jan 2024 20:45:22 +0000
Message-ID: <277068.c1875948989@nixpkgs.nixlore.dev>
In-Reply-To: <277068@nixpkgs.nixlore.dev>
References: <277068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277068#issuecomment-1875948989
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 277068` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- chatgpt-retrieval-plugin
- chatgpt-retrieval-plugin.dist
- home-assistant-component-tests.openai_conversation

  2 packages failed to build:

- llm (python311Packages.llm)
- llm.dist (python311Packages.llm.dist)

  25 packages built:

- chatblade
- chatblade.dist
- checkov
- checkov.dist
- imaginer
- khoj
- khoj.dist
- openai (python311Packages.openai)
- openai.dist (python311Packages.openai.dist)
- pentestgpt
- pentestgpt.dist
- python310Packages.guidance
- python310Packages.guidance.dist
- python310Packages.litellm
- python310Packages.litellm.dist
- python310Packages.minichain
- python310Packages.minichain.dist
- python310Packages.openai
- python310Packages.openai.dist
- python311Packages.guidance
- python311Packages.guidance.dist
- python311Packages.litellm
- python311Packages.litellm.dist
- shell-genie
- shell-genie.dist
