From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.openai: 1.6.1 -> 1.7.1
Date: Mon, 15 Jan 2024 01:15:53 +0000
Message-ID: <280227.c1891155845@nixpkgs.nixlore.dev>
In-Reply-To: <280227@nixpkgs.nixlore.dev>
References: <280227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280227#issuecomment-1891155845
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 280227` at 3e3dceda run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- chatgpt-retrieval-plugin
- home-assistant-component-tests.openai_conversation

  7 packages failed to build:

- khoj
- llm <https://gist.github.com/natsukium/34e25795129fde1eaa288067cbcec109> (python311Packages.llm)
- open-interpreter
- pentestgpt
- python310Packages.guidance
- python311Packages.guidance
- shell-genie <https://gist.github.com/natsukium/21dd59bcd9ce5d43ece364481407fb42>

  8 packages built successfully:

- chatblade
- checkov
- imaginer
- openai (python311Packages.openai)
- python310Packages.litellm
- python310Packages.minichain
- python310Packages.openai
- python311Packages.litellm
