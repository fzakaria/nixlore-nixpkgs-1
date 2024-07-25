From: "cfhammill" <cfhammill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.spacy, python3Packages.wandb
Date: Thu, 25 Jul 2024 16:54:37 +0000
Message-ID: <329949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329949
X-GitHub-Login: cfhammill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

nix-shell -p 'python3Packages.wandb'

### Build log

```
 error: Package ‘python3.11-youtube-dl-2021.12.17’ in /mnt/data/home/HammillC/documents/nixpkgs/pkgs/tools/misc/youtube-dl/default.nix:84 is marked as insecure, refusing to evaluate.


       Known issues:
        - youtube-dl is unmaintained, migrate to yt-dlp, if possible
```

### Additional context

Fixed by fixing moviepy as in https://github.com/NixOS/nixpkgs/pull/329762

### Notify maintainers

@samuela

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/329949
