From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pip-tools: fix build
Date: Sun, 21 Apr 2024 16:32:12 +0000
Message-ID: <305770.c2068127309@nixpkgs.nixlore.dev>
In-Reply-To: <305770@nixpkgs.nixlore.dev>
References: <305770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305770#issuecomment-2068127309
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 305770` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- python311Packages.bentoml
- python311Packages.bentoml.dist
- python311Packages.openllm
- python311Packages.openllm.dist
- python312Packages.bentoml
- python312Packages.bentoml.dist

  1 package failed to build:

- windmill

  4 packages built:

- python311Packages.pip-tools
- python311Packages.pip-tools.dist
- python312Packages.pip-tools
- python312Packages.pip-tools.dist

windmill failure expected: https://hydra.nixos.org/build/253328150
