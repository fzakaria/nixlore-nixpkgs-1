From: "lucasbclarke" <lucasbclarke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] vimPlugins: add blender-nvim, nui-components-nvim and nvim-dap-repl-highlights
Date: Thu, 10 Dec 2026 19:36:48 +0000
Message-ID: <600468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600468
X-GitHub-Login: lucasbclarke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210193648.ANIa_c5pod_NGycuRbQQevC-ez-G4Qkj9D_JqvpN4Bk@z>

Add three new Neovim plugins:
- [blender.nvim](https://github.com/b0o/blender.nvim)
- [nui-components.nvim](https://github.com/grapp-dev/nui-components.nvim)
- [nvim-dap-repl-highlights](https://github.com/LiadOz/nvim-dap-repl-highlights)

`nvim-dap-repl-highlights` includes a custom `buildPhase` to compile the Tree-sitter parser.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- Built on platform:
 - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin

---
GitHub: https://github.com/NixOS/nixpkgs/pull/600468
base-commit: b12de79c64c80c01b0c2c812a8b14b13d3518559
