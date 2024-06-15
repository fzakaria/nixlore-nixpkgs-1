From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: baresip refers to /nix/store paths in the config file
Date: Sat, 15 Jun 2024 08:12:52 +0000
Message-ID: <320010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320010
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
baresip generates a configuration file that contains references to files in the Nix store. Specifically directories containing audio files `audio_path` and shared objects `module_path`. Needless to say, when the hash changes baresip breaks.

### Steps To Reproduce
Steps to reproduce the behavior:
1. run `nix-shell -p baresip --run baresip`
2. look at `~/.baresip/config`

### Notify maintainers
@7c6f434c @ehmry

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/320010
