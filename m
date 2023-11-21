From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.openllm: 0.3.9 -> 0.4.22; python311Packages.httpx-auth: init at 0.18.0
Date: Tue, 21 Nov 2023 04:45:31 +0000
Message-ID: <268863.c1820233526@nixpkgs.nixlore.dev>
In-Reply-To: <268863@nixpkgs.nixlore.dev>
References: <268863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268863#issuecomment-1820233526
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 268863` at 4b7646bb run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python310Packages.httpx-auth <https://gist.github.com/natsukium/4f8c50e6a5fc46344ebc42265f54b64d>
- python311Packages.httpx-auth <https://gist.github.com/natsukium/9d50bd7c58941c058fd7076e6ea68ebd>

  4 packages built successfully:

- python310Packages.openllm-client
- python310Packages.openllm-core
- python311Packages.openllm-client
- python311Packages.openllm-core

--------

Result of `nixpkgs-review pr 268863` at 4b7646bb run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- python310Packages.openllm <https://gist.github.com/natsukium/6c2ddf6322d55355af8a26365a21ab97>

  7 packages built successfully:

- python310Packages.httpx-auth
- python310Packages.openllm-client
- python310Packages.openllm-core
- python311Packages.httpx-auth
- python311Packages.openllm
- python311Packages.openllm-client
- python311Packages.openllm-core
