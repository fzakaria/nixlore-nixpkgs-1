From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.schema-companion-nvim: init at 2025-06-05
Date: Mon, 09 Jun 2025 08:12:54 +0000
Message-ID: <415191.c2955028090@nixpkgs.nixlore.dev>
In-Reply-To: <415191@nixpkgs.nixlore.dev>
References: <415191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415191#issuecomment-2955028090
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 415191 --package vimPlugins.schema-companion-nvim`
Commit: `98230ce522c9dee1e17809773c3f69f084558b1f`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- vimPlugins.schema-companion-nvim

---
### `aarch64-linux`

  :x: 1 package failed to build:

- vimPlugins.schema-companion-nvim

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- vimPlugins.schema-companion-nvim

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- vimPlugins.schema-companion-nvim

---

Error logs: `x86_64-linux`

vimPlugins.schema-companion-nvim
<pre>
======================================================
Require check succeeded for the following modules:
  - schema-companion.lsp
  - schema-companion.context
  - schema-companion.config
  - schema-companion.schema
  - schema-companion.matchers.init
  - schema-companion.matchers.cloud-init
  - schema-companion.log
  - schema-companion.health
  - schema-companion
All lua modules were checked.

Require check failed for the following modules:
  - schema-companion.utils
  - schema-companion.matchers.kubernetes

Checkout https://nixos.org/manual/nixpkgs/unstable/#testing-neovim-plugins-neovim-require-check
======================================================</pre>

---

Error logs: `aarch64-linux`

vimPlugins.schema-companion-nvim
<pre>
======================================================
Require check succeeded for the following modules:
  - schema-companion.context
  - schema-companion
  - schema-companion.lsp
  - schema-companion.health
  - schema-companion.log
  - schema-companion.matchers.cloud-init
  - schema-companion.matchers.init
  - schema-companion.schema
  - schema-companion.config
All lua modules were checked.

Require check failed for the following modules:
  - schema-companion.matchers.kubernetes
  - schema-companion.utils

Checkout https://nixos.org/manual/nixpkgs/unstable/#testing-neovim-plugins-neovim-require-check
======================================================</pre>

---

Error logs: `x86_64-darwin`

vimPlugins.schema-companion-nvim
<pre>
======================================================
Require check succeeded for the following modules:
  - schema-companion
  - schema-companion.health
  - schema-companion.lsp
  - schema-companion.config
  - schema-companion.context
  - schema-companion.schema
  - schema-companion.log
  - schema-companion.matchers.init
  - schema-companion.matchers.cloud-init
All lua modules were checked.

Require check failed for the following modules:
  - schema-companion.utils
  - schema-companion.matchers.kubernetes

Checkout https://nixos.org/manual/nixpkgs/unstable/#testing-neovim-plugins-neovim-require-check
======================================================</pre>

---

Error logs: `aarch64-darwin`

vimPlugins.schema-companion-nvim
<pre>
======================================================
Require check succeeded for the following modules:
  - schema-companion
  - schema-companion.health
  - schema-companion.lsp
  - schema-companion.config
  - schema-companion.context
  - schema-companion.schema
  - schema-companion.log
  - schema-companion.matchers.init
  - schema-companion.matchers.cloud-init
All lua modules were checked.

Require check failed for the following modules:
  - schema-companion.utils
  - schema-companion.matchers.kubernetes

Checkout https://nixos.org/manual/nixpkgs/unstable/#testing-neovim-plugins-neovim-require-check
======================================================</pre>
