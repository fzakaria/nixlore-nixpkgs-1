From: "antipatico" <antipatico@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgs.vscode-extensions.ban.spellright: command 'spellright:*' not found
Date: Thu, 24 Oct 2024 14:45:43 +0000
Message-ID: <350960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350960
X-GitHub-Login: antipatico
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The `vscode-extension.ban.spellright` does pkg not work, throwing `command not found` for any selection in the `CTRL+SHIFT+P` menu.

### Steps To Reproduce
1. Install `vscode-with-extension` and add  `vscode.ban.spellright` to your list of extensions.
2. Open a file
3. Select a `Spellright: ...` item in the `CTRL+SHIFT+P` menu

### Expected behavior
The extension should work and not throw any error.

### Screenshots
![image](https://github.com/user-attachments/assets/f6d7d687-6815-47f0-a25c-6d131e6a86d0)


### Additional context
This is how I installed vscode / vscodium (tested and not working on both):
```nix
environment.systemPackages = with pkgs; [
      (vscode-with-extensions.override {
        vscode = vscodium;
        vscodeExtensions = with vscode-extensions; [
          jnoortheen.nix-ide
          mkhl.direnv
          ms-python.python
          llvm-vs-code-extensions.vscode-clangd
          ban.spellright
          # ms-python.vscode-pylance
        ];
      })
];
```

### Notify maintainers
@jackyliu16 

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.56, NixOS, 24.05 (Uakari), 24.05.20241019.a9b86fc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/350960
