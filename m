From: "A1ca7raz" <A1ca7raz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Spotify failed to start
Date: Fri, 31 May 2024 17:18:23 +0000
Message-ID: <316216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316216
X-GitHub-Login: A1ca7raz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.
Spotify failed to start.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run `spotify` in the terminal

### Expected behavior
A clear and concise description of what you expected to happen.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.
```console
[nix-shell:~]$ spotify
/nix/store/b56s7fa6wjjh2wm0qrn7rjivxi6517yr-spotify-1.2.31.1205.g4d59ad7c/bin/spotify: /nix/store/75pcj32diphaf65qfh4ajy8yl4chzyb9-curl-8.7.1/lib/libcurl-gnutls.so.4: no version information available (required by /nix/store/b56s7fa6wjjh2wm0qrn7rjivxi6517yr-spotify-1.2.31.1205.g4d59ad7c/bin/spotify)
/nix/store/b56s7fa6wjjh2wm0qrn7rjivxi6517yr-spotify-1.2.31.1205.g4d59ad7c/share/spotify/.spotify-wrapped: /nix/store/75pcj32diphaf65qfh4ajy8yl4chzyb9-curl-8.7.1/lib/libcurl-gnutls.so.4: no version information available (required by /nix/store/b56s7fa6wjjh2wm0qrn7rjivxi6517yr-spotify-1.2.31.1205.g4d59ad7c/share/spotify/.spotify-wrapped)
/nix/store/b56s7fa6wjjh2wm0qrn7rjivxi6517yr-spotify-1.2.31.1205.g4d59ad7c/share/spotify/.spotify-wrapped: /nix/store/75pcj32diphaf65qfh4ajy8yl4chzyb9-curl-8.7.1/lib/libcurl-gnutls.so.4: no version information available (required by /nix/store/b56s7fa6wjjh2wm0qrn7rjivxi6517yr-spotify-1.2.31.1205.g4d59ad7c/share/spotify/.spotify-wrapped)
```
### Notify maintainers

@jtojnar

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.10-xanmod1, NixOS, 24.11 (Vicuña), 24.11.20240529.ad57eef`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/vydlb8hnc7rrihkh3lys2a5y3wcj98kb-qgbn0imyridkb9527v6gnv6z3jzzprb9-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/316216
