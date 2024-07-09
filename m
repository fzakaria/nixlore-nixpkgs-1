From: "anthr76" <anthr76@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: doppler
Date: Tue, 09 Jul 2024 19:16:17 +0000
Message-ID: <325915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325915
X-GitHub-Login: anthr76
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *doppler* on apple silicon

### Build log
```
doppler> Running phase: installPhase
doppler> evaling implicit 'postInstall' string hook
doppler> Unable to create config directory /homeless-shelter/.doppler
doppler> Doppler Error: mkdir /homeless-shelter/.doppler: no such file or directory
doppler> Unable to create config directory /homeless-shelter/.doppler
doppler> Doppler Error: mkdir /homeless-shelter/.doppler: no such file or directory
doppler> Unable to create config directory /homeless-shelter/.doppler
doppler> Doppler Error: mkdir /homeless-shelter/.doppler: no such file or directory
```
https://gist.github.com/anthr76/34b8a163b757de4f4a3e2c827cdc985c

### Additional context

Add any other context about the problem here.

### Notify maintainers

@r-ryantm
@tomberek

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
nix run nixpkgs#nix-info -- "-m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.5.0, macOS 14.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.4`
 - nixpkgs: `/Users/omit/.nix-defexpr/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/325915
