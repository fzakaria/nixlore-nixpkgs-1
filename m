From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.essentials: disable broken tests on darwin
Date: Sat, 03 May 2025 10:01:03 +0000
Message-ID: <403529.c2848550176@nixpkgs.nixlore.dev>
In-Reply-To: <403529@nixpkgs.nixlore.dev>
References: <403529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403529#issuecomment-2848550176
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 403529`

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/14809789627

---
### `x86_64-linux`

  :white_check_mark: 12 packages built:

- python312Packages.essentials
- python312Packages.essentials-openapi
- python312Packages.essentials-openapi.dist
- python312Packages.essentials.dist
- python312Packages.neoteroi-mkdocs
- python312Packages.neoteroi-mkdocs.dist
- python313Packages.essentials
- python313Packages.essentials-openapi
- python313Packages.essentials-openapi.dist
- python313Packages.essentials.dist
- python313Packages.neoteroi-mkdocs
- python313Packages.neoteroi-mkdocs.dist

---
### `aarch64-linux`

  :white_check_mark: 12 packages built:

- python312Packages.essentials
- python312Packages.essentials-openapi
- python312Packages.essentials-openapi.dist
- python312Packages.essentials.dist
- python312Packages.neoteroi-mkdocs
- python312Packages.neoteroi-mkdocs.dist
- python313Packages.essentials
- python313Packages.essentials-openapi
- python313Packages.essentials-openapi.dist
- python313Packages.essentials.dist
- python313Packages.neoteroi-mkdocs
- python313Packages.neoteroi-mkdocs.dist

---
### `x86_64-darwin`

  :x: 4 packages failed to build:

- python313Packages.essentials-openapi
- python313Packages.essentials-openapi.dist
- python313Packages.neoteroi-mkdocs
- python313Packages.neoteroi-mkdocs.dist

  :white_check_mark: 8 packages built:

- python312Packages.essentials
- python312Packages.essentials-openapi
- python312Packages.essentials-openapi.dist
- python312Packages.essentials.dist
- python312Packages.neoteroi-mkdocs
- python312Packages.neoteroi-mkdocs.dist
- python313Packages.essentials
- python313Packages.essentials.dist

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- python313Packages.essentials-openapi
- python313Packages.essentials-openapi.dist
- python313Packages.neoteroi-mkdocs
- python313Packages.neoteroi-mkdocs.dist

  :white_check_mark: 8 packages built:

- python312Packages.essentials
- python312Packages.essentials-openapi
- python312Packages.essentials-openapi.dist
- python312Packages.essentials.dist
- python312Packages.neoteroi-mkdocs
- python312Packages.neoteroi-mkdocs.dist
- python313Packages.essentials
- python313Packages.essentials.dist
