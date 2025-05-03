From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.essentials: disable broken tests on darwin
Date: Sat, 03 May 2025 12:22:05 +0000
Message-ID: <403529.c2848604708@nixpkgs.nixlore.dev>
In-Reply-To: <403529@nixpkgs.nixlore.dev>
References: <403529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403529#issuecomment-2848604708
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is it the networking port was used by `python3.12-essentials-openapi`?

That sounds plausible, yes.

When I trigger multiple runs of nixpkgs-review, each targeting a single one of the failing packages, I can get myself to this result:

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 403529`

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
### `aarch64-darwin`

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
