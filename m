From: "adueck" <adueck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't start Racket in `nix-shell` with `racket` or `racket-minimal`
Date: Tue, 28 Nov 2023 18:08:58 +0000
Message-ID: <270706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270706
X-GitHub-Login: adueck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When starting a nix-shell with `racket` or `racket-minimal` on MacOS (Using M1 MacBook Air - Ventura 13.0.1), the `racket` command does not run.

### Steps To Reproduce
Steps to reproduce the behavior:
```console
$ nix-shell -p racket
...
[nix-shell:~]$ racket
```
### Expected behavior
The Racket repl should run.

### Screenshots
`
https://github.com/NixOS/nixpkgs/assets/12955501/7ac6ce8f-5d24-4134-a220-61f79d58bf07

### Additional context
Add any other context about the problem here.

### Notify maintainers

@henrytill @vrthra

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"
these 2 paths will be fetched (0.01 MiB download, 0.11 MiB unpacked):
  /nix/store/ww2aj2qyn7mpd6pizy8ik22bdpzivf03-DarwinTools-1
  /nix/store/ngbvqkdnz9yaxmf9qc1lpyr05ya9g1k4-nix-info
copying path '/nix/store/ww2aj2qyn7mpd6pizy8ik22bdpzivf03-DarwinTools-1' from 'https://cache.nixos.org'...
copying path '/nix/store/ngbvqkdnz9yaxmf9qc1lpyr05ya9g1k4-nix-info' from 'https://cache.nixos.org'...
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.1.0, macOS 13.0.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.19.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
### Priorities

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/270706
