From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.pynndescent: disable on aarch64-linux
Date: Mon, 03 Mar 2025 07:40:14 +0000
Message-ID: <386620.c2693519041@nixpkgs.nixlore.dev>
In-Reply-To: <386620@nixpkgs.nixlore.dev>
References: <386620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386620#issuecomment-2693519041
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 386620`

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- python312Packages.scikit-tda
- python312Packages.scikit-tda.dist
- python312Packages.umap-learn
- python312Packages.umap-learn.dist
- python313Packages.scikit-tda
- python313Packages.scikit-tda.dist
- python313Packages.umap-learn
- python313Packages.umap-learn.dist

  :white_check_mark: 4 packages built:

- python312Packages.pynndescent
- python312Packages.pynndescent.dist
- python313Packages.pynndescent
- python313Packages.pynndescent.dist

---
### `aarch64-linux`

  :x: 12 packages failed to build:

- python312Packages.pynndescent
- python312Packages.pynndescent.dist
- python312Packages.scikit-tda
- python312Packages.scikit-tda.dist
- python312Packages.umap-learn
- python312Packages.umap-learn.dist
- python313Packages.pynndescent
- python313Packages.pynndescent.dist
- python313Packages.scikit-tda
- python313Packages.scikit-tda.dist
- python313Packages.umap-learn
- python313Packages.umap-learn.dist

---
### `x86_64-darwin`

  :x: 8 packages failed to build:

- python312Packages.scikit-tda
- python312Packages.scikit-tda.dist
- python312Packages.umap-learn
- python312Packages.umap-learn.dist
- python313Packages.scikit-tda
- python313Packages.scikit-tda.dist
- python313Packages.umap-learn
- python313Packages.umap-learn.dist

  :white_check_mark: 4 packages built:

- python312Packages.pynndescent
- python312Packages.pynndescent.dist
- python313Packages.pynndescent
- python313Packages.pynndescent.dist

---
### `aarch64-darwin`

  :x: 8 packages failed to build:

- python312Packages.scikit-tda
- python312Packages.scikit-tda.dist
- python312Packages.umap-learn
- python312Packages.umap-learn.dist
- python313Packages.scikit-tda
- python313Packages.scikit-tda.dist
- python313Packages.umap-learn
- python313Packages.umap-learn.dist

  :white_check_mark: 4 packages built:

- python312Packages.pynndescent
- python312Packages.pynndescent.dist
- python313Packages.pynndescent
- python313Packages.pynndescent.dist
