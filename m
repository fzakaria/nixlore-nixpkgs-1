From: "quickdudley" <quickdudley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ibus libpinyin not translating keypresses
Date: Mon, 20 Nov 2023 00:29:49 +0000
Message-ID: <268611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268611
X-GitHub-Login: quickdudley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I can enable the "Chinese - intelligent pinyin" input method in the ibus preferences and select it in the ibus input method selector but when I try to type something in Chinese the character selection box doesn't appear and the text is not modified by the input method.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Select a text input in a program that supports ibus, such as a form input in Firefox
2. Select the "Chinese - intelligent pinyin" input method
3. Type something

### Expected behavior
The initially typed characters should appear highlighted, and a character selection box containing Chinese characters should appear.

### Additional context
Using Cinnamon desktop environment

### Notify maintainers

@linsui @ericsagnes 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
jeremy@shelley:~$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.62, NixOS, 23.05 (Stoat), 23.05.4873.8e5e424b1c05`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/home/jeremy/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/268611
