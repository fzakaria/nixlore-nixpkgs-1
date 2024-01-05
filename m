From: "zaphar" <zaphar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nvim-treesitter-context is broken on current 23.11
Date: Fri, 05 Jan 2024 21:05:54 +0000
Message-ID: <279013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279013
X-GitHub-Login: zaphar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
nvim-treesitter-context neovim plugin is broken. 

### Steps To Reproduce
Install neovim with the nvim-treesitter-context plugin.

### Expected behavior
Context information renders properly when editing supported languages.

### Additional context
It looks to me like any revision of the plugin after [e6b743ccd4e780bc9cd85b707de67df72eea1a23](https://github.com/nvim-treesitter/nvim-treesitter-context/commit/e6b743ccd4e780bc9cd85b707de67df72eea1a23) is broken. They did a refactor and after that you get errors trying to load the `treesitter-context.context` lua module.

### Notify maintainers
@jonringer, @figsoda, @softinio, @teto


### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.6.0, macOS 13.6.1`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.15.1`
 - channels(root): `"nixpkgs"`
 - channels(zaphar): `"darwin"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/279013
