From: "manuel-plavsic" <manuel-plavsic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `flutter323` does not actually provide the beta version
Date: Sat, 22 Jun 2024 17:04:38 +0000
Message-ID: <321798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321798
X-GitHub-Login: manuel-plavsic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`flutter323` does not actually provide the beta version; instead, it provides flutter 3.22.

### Steps To Reproduce
Steps to reproduce the behavior:
1. run `flutter --version`. For me, the output is:
   ```
    ❯ flutter --version
    Flutter 3.22.2 • channel stable • https://github.com/flutter/flutter.git
    Framework • revision nixpkgs000 () • 1970-01-01 00:00:00
    Engine • revision edd8546116
    Tools • Dart 3.4.3 • DevTools 2.34.3
    ```  
2. however, `dart --version` correctly outputs `Dart SDK version: 3.5.0-180.3.beta (beta) (Wed Jun 5 15:06:15 2024 +0000) on "linux_x64"`.
3. I tried running `flutter clean`, but it did not help.
4. `which flutter` shows `/nix/store/6yrk78xybaj11akan3pfx1mwzi0zm7di-flutter-wrapped-3.23.0-0.1.pre-sdk-links/bin/flutter`

### Notify maintainers

@RossComputerGuy 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.12, NixOS, 24.11 (Vicuna), 24.11.20240620.d603719`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/xfpiyfgf6y30fxk5ngv0cjn474qfr3sj-source
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/321798
