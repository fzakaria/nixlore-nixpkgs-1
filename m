From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [25.05] haskellPackages.selda-sqlite: unbreak
Date: Sat, 31 May 2025 07:23:19 +0000
Message-ID: <412515.c2924569842@nixpkgs.nixlore.dev>
In-Reply-To: <412515@nixpkgs.nixlore.dev>
References: <412515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412515#issuecomment-2924569842
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 412515`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- haskellPackages.selda-json
- haskellPackages.selda-json.doc

  :white_check_mark: 4 packages built:

- haskellPackages.selda
- haskellPackages.selda-sqlite
- haskellPackages.selda-sqlite.doc
- haskellPackages.selda.doc

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- haskellPackages.selda-json
- haskellPackages.selda-json.doc

  :white_check_mark: 4 packages built:

- haskellPackages.selda
- haskellPackages.selda-sqlite
- haskellPackages.selda-sqlite.doc
- haskellPackages.selda.doc

---
### `x86_64-darwin`

  :x: 2 packages failed to build:

- haskellPackages.selda-json
- haskellPackages.selda-json.doc

  :white_check_mark: 4 packages built:

- haskellPackages.selda
- haskellPackages.selda-sqlite
- haskellPackages.selda-sqlite.doc
- haskellPackages.selda.doc

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- haskellPackages.selda-json
- haskellPackages.selda-json.doc

  :white_check_mark: 4 packages built:

- haskellPackages.selda
- haskellPackages.selda-sqlite
- haskellPackages.selda-sqlite.doc
- haskellPackages.selda.doc

---

selda-json builds fine on master. It fails with:
```
       > Error: Setup: Encountered missing or private dependencies:
       > aeson >=1.0 && <2.2
```
Might wanna fix that as well while at it (or not, fine, too).
