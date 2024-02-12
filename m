From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] libgit2: drop all old versions
Date: Mon, 12 Feb 2024 03:42:14 +0000
Message-ID: <288149.r1874519251@nixpkgs.nixlore.dev>
In-Reply-To: <288149@nixpkgs.nixlore.dev>
References: <288149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288149#pullrequestreview-1874519251
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

@SuperSandro2000 great stuff, always good to remove things

Result of `nixpkgs-review pr 288149` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  15 packages built:

- bat-extras.prettybat
- biome
- cargo-audit
- cargo-codspeed
- cargo-generate
- cargo-ui
- cargo-unused-features
- cargo-update
- cargo-workspaces
- git-dive
- git-mit
- nix-init
- projectable
- shfmt
- vscode-extensions.foxundermoon.shell-format

<hr/>

Result of `nixpkgs-review pr 288149` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- cargo-generate

  13 packages built:

- bat-extras.prettybat
- biome
- cargo-audit
- cargo-codspeed
- cargo-ui
- cargo-unused-features
- cargo-update
- cargo-workspaces
- git-dive
- git-mit
- nix-init
- projectable
- shfmt

Reviewed-by: kirillrdy <kirillrdy@users.noreply.github.com>
