From: "chunjiw" <chunjiw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: code-server
Date: Sat, 03 Feb 2024 22:18:36 +0000
Message-ID: <286166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286166
X-GitHub-Login: chunjiw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build code-server

### Build log

```
error: builder for '/nix/store/d77dl41r3kk6qk31sl1gnzvjp3r0g1h2-code-server-4.19.1.drv' failed with exit code 1;
       last 10 log lines:
       > [22:08:27] Finished compile-api-proposal-names after 149 ms
       > [22:08:27] Starting compile-src ...
       > [22:08:46] [mangler] Done collecting. Classes: 7143. Exported symbols: 8704
       > [22:08:48] [mangler] Done creating class replacements
       > [22:08:48] [mangler] Starting prepare rename edits
       > [22:08:49] Starting compilation...
       > error Command failed with signal "SIGKILL".
       > info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.
       > error Command failed with exit code 1.
       > info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.
       For full logs, run 'nix log /nix/store/d77dl41r3kk6qk31sl1gnzvjp3r0g1h2-code-server-4.19.1.drv'.
error: 1 dependencies of derivation '/nix/store/bfqswn8r1h60jdd4fxix0kn00g3v1hgw-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/x952qxri8pixzmsji2cd89hlb4xgd482-nixos-system-nixplay-24.05.20240131.b8b232a.drv' failed to build
```

### Additional context

I'm using flake unstable channel

### Notify maintainers

@drupol

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.01 MiB download, 0.05 MiB unpacked):
  /nix/store/wr08yanv2bjrphhi5aai12hf2qz5kvic-stdenv-linux
copying path '/nix/store/wr08yanv2bjrphhi5aai12hf2qz5kvic-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.69, NixOS, 23.11 (Tapir), 23.11.20240124.a77ab16`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/286166
