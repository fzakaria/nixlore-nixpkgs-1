From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.openai: 0.28.1 -> 1.3.4
Date: Tue, 07 Nov 2023 14:14:28 +0000
Message-ID: <265946.c1798609309@nixpkgs.nixlore.dev>
In-Reply-To: <265946@nixpkgs.nixlore.dev>
References: <265946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265946#issuecomment-1798609309
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 265946` at 4544e9e9 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- chatgpt-retrieval-plugin

  4 packages failed to build:

- home-assistant-component-tests.openai_conversation <https://gist.github.com/natsukium/695685a191ab316af1797db27f807961>
- pentestgpt
- python310Packages.langchain <https://gist.github.com/natsukium/3c9a1552d75809522fc429ef224d059d>
- python311Packages.langchain <https://gist.github.com/natsukium/c89a219ce2648351ace952a9eb116e48>

  14 packages built successfully:

- chatblade
- checkov
- imaginer
- khoj
- open-interpreter
- openai (python311Packages.openai)
- openai-full
- python310Packages.guidance
- python310Packages.litellm
- python310Packages.minichain
- python310Packages.openai
- python311Packages.guidance
- python311Packages.litellm
- shell-genie
