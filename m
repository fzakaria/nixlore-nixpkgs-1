From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cxxopts: set C++ std to 17 to fix building with icu4c-76.1
Date: Mon, 24 Feb 2025 15:37:34 +0000
Message-ID: <384606.c2678843406@nixpkgs.nixlore.dev>
In-Reply-To: <384606@nixpkgs.nixlore.dev>
References: <384606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384606#issuecomment-2678843406
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 384606`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- bt-migrate

  :x: 1 package failed to build:

- opensplatWithCuda

  :white_check_mark: 21 packages built:

- avizo
- cxxopts
- docling (python312Packages.docling)
- docling.dist (python312Packages.docling.dist)
- nwg-panel
- nwg-panel.dist
- opensplat
- osmscout-server
- pamixer
- python312Packages.deepsearch-glm
- python312Packages.deepsearch-glm.dist
- python312Packages.docling-parse
- python312Packages.docling-parse.dist
- python313Packages.deepsearch-glm
- python313Packages.deepsearch-glm.dist
- python313Packages.docling
- python313Packages.docling-parse
- python313Packages.docling-parse.dist
- python313Packages.docling.dist
- tremotesf
- valhalla

That cuda thing took too long so I killed it.
