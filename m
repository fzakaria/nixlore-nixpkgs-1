From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kdePackages.skanpage does not support OCR even though tesseract is installed
Date: Mon, 27 May 2024 08:57:28 +0000
Message-ID: <315039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315039
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I have `kdePackages.skanpage` and `tesseract` installed.

Tesseract sees the language files:
```
❯ tesseract --list-langs | wc -l
130
```

Skanpage cannot OCR my document for the reason of missing language files: 
![image](https://github.com/NixOS/nixpkgs/assets/63082/4c23ffd7-1ae9-499d-b25c-6b87c8b4fea1)

### Steps To Reproduce

Steps to reproduce the behavior:
1. Install `kdePackages.skanpage` and `tesseract`
2. Scan a document using Skanpage
3. Click "Export PDF"

### Expected behavior

Skanpage should be able to OCR my document.

### Notify maintainers

@schuelermine, @ilya-fedin, @LunNova, @mjm, @NickCao, @ttuegel 

### Metadata

```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.1, NixOS, 24.05 (Uakari), 24.05.20240524.d12251e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/hp43s4p11vbq7qfw6v8w32vlfa9z9mry-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/315039
