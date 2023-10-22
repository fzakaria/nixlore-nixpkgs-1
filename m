From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.langchain: 0.0.291 -> 0.0.320; python311Packages.langsmith: 0.0.37 -> 0.0.49
Date: Sun, 22 Oct 2023 07:19:30 +0000
Message-ID: <262685.c1774017824@nixpkgs.nixlore.dev>
In-Reply-To: <262685@nixpkgs.nixlore.dev>
References: <262685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262685#issuecomment-1774017824
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 262685` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  10 packages failed to build:

- pentestgpt
- pentestgpt.dist
- python310Packages.langchain
- python310Packages.langchain.dist
- python310Packages.langsmith
- python310Packages.langsmith.dist
- python311Packages.langchain
- python311Packages.langchain.dist
- python311Packages.langsmith
- python311Packages.langsmith.dist

EDIT:
`accelerate` on which langchain depends is already broken.
