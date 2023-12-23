From: "hervyqa" <hervyqa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: media-downloader: requires mutagen module to embed thumbnail
Date: Sat, 23 Dec 2023 09:23:19 +0000
Message-ID: <276253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276253
X-GitHub-Login: hervyqa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`media-downloader` cannot embed thumbnail.

### Steps To Reproduce
Steps to reproduce the behavior:
1. install `media-downloader`
2. enter URL: `https://yewtu.be/watch?v=5YWRREgi8dA` for example
3. download option: `-f bestaudio -x --embed-thumbnail`

### Expected behavior
Video/audio can be embedded with thumbnail.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
```
ERROR: Postprocessing: module mutagen was not found. Please install using `python -m pip install mutagen`
[media-downloader] Download Failed(ErrorCode=1)
```

### Notify maintainers

@zendo 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.4, NixOS, 24.05 (Uakari), 24.05pre556224.2c7f3c0fb7c0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(hervyqa): `""`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/276253
