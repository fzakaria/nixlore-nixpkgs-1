From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.pylance: 0.17.0 -> 0.18.2; python312Packages.lancedb: 0.13.0 -> 0.14.0
Date: Tue, 29 Oct 2024 17:11:40 +0000
Message-ID: <352139.c2444882736@nixpkgs.nixlore.dev>
In-Reply-To: <352139@nixpkgs.nixlore.dev>
References: <352139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352139#issuecomment-2444882736
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 352139` at c931001a run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  :x: 4 packages failed to build:

- python311Packages.graphrag
- python311Packages.lancedb <https://gist.github.com/natsukium/5fd62d09830eb532aa4f2adf48ff069f>
- python312Packages.graphrag
- python312Packages.lancedb <https://gist.github.com/natsukium/a540a4b38fccae2571970ed12b3aef6d>

  :white_check_mark: 2 packages built:

- python311Packages.pylance
- python312Packages.pylance

--------

Result of `nixpkgs-review pr 352139` at c931001a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  :white_check_mark: 6 packages built:

- python311Packages.graphrag
- python311Packages.lancedb
- python311Packages.pylance
- python312Packages.graphrag
- python312Packages.lancedb
- python312Packages.pylance
