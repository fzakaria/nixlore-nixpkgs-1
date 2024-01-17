From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Logseq 0.10.3 does not launch
Date: Wed, 17 Jan 2024 11:54:10 +0000
Message-ID: <281531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281531
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Logseq does not open. 

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open Logseq

### Expected behavior
Logseq opens.

### Additional context
It is worth mentioning this is on Hyprland with Nvidia's proprietary drivers as that has been a problematic combination for Electron packages in the past (though most seem to work as of now).

Running Logseq from a shell outputs `(rsapi) init loggers` and nothing else. 

Logseq's log file content: 
```
[2024-01-17 12:16:03.476] [info] Logseq App(0.10.3) Starting... 
[2024-01-17 12:16:03.479] [info] restore proxy settings {:type "system"}
[2024-01-17 12:16:03.480] [info] set proxy to {:type "system"}
[2024-01-17 12:16:05.107] [debug] :electron.handler/watch-dir {:path "/home/kama/.logseq/config"}
[2024-01-17 12:16:12.649] [info] open-url {:url "/nix/store/k5v3kbyvlcz2n3pr2vam9hfxhbqp9m72-logseq-0.10.3/share/logseq/resources/app"}
[2024-01-17 12:16:12.649] [info] upon opening non-url {:error #object[TypeError TypeError [ERR_INVALID_URL]: Invalid URL]}
[2024-01-17 12:22:04.995] [info] open-url {:url "/nix/store/k5v3kbyvlcz2n3pr2vam9hfxhbqp9m72-logseq-0.10.3/share/logseq/resources/app"}
[2024-01-17 12:22:04.996] [info] upon opening non-url {:error #object[TypeError TypeError [ERR_INVALID_URL]: Invalid URL]}
[2024-01-17 12:22:59.572] [info] open-url {:url "/nix/store/k5v3kbyvlcz2n3pr2vam9hfxhbqp9m72-logseq-0.10.3/share/logseq/resources/app"}
[2024-01-17 12:22:59.573] [info] upon opening non-url {:error #object[TypeError TypeError [ERR_INVALID_URL]: Invalid URL]}
[2024-01-17 12:28:03.370] [info] open-url {:url "/nix/store/k5v3kbyvlcz2n3pr2vam9hfxhbqp9m72-logseq-0.10.3/share/logseq/resources/app"}
[2024-01-17 12:28:03.370] [info] upon opening non-url {:error #object[TypeError TypeError [ERR_INVALID_URL]: Invalid URL]}
[2024-01-17 12:28:07.308] [info] open-url {:url "/nix/store/k5v3kbyvlcz2n3pr2vam9hfxhbqp9m72-logseq-0.10.3/share/logseq/resources/app"}
[2024-01-17 12:28:07.308] [info] upon opening non-url {:error #object[TypeError TypeError [ERR_INVALID_URL]: Invalid URL]}
```

### Notify maintainers
@kilianar

### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.0, NixOS, 24.05 (Uakari), 24.05.20240115.c3e128f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.19.2`
 - nixpkgs: `/nix/store/11zbgb8j7wnnccbbjcq0q556h28g7p4r-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/281531
