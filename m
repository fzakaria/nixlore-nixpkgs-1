From: "Lewenhaupt" <Lewenhaupt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zsh-abbr does not include completions
Date: Sat, 12 Oct 2024 16:13:49 +0000
Message-ID: <348110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348110
X-GitHub-Login: Lewenhaupt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
zsh-abbr package does not include completions file in the install.

### Steps To Reproduce
Steps to reproduce the behavior:
1. add zsh-abbr package
2. check if completions are present in the store
3. see that completions are missing. Only the abbr.plugin.zsh file is present

### Expected behavior
abbr completions should be available in the store such that it can be manually sourced or automatically sourced via the home-manager program for zsh-abbr.

### Notify maintainers
@icy-thought

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.2, NixOS, 24.11 (Vicuna), 24.11.20241009.5633bcf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/60sn02zhawl3kwn0r515zff3h6hg6ydz-source`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/348110
