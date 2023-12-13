From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: aacgain: autoreconf: error: 'configure.ac' is required
Date: Wed, 13 Dec 2023 06:21:03 +0000
Message-ID: <273907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273907
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix build nixpkgs/a9bf124c46ef298113270b1f84a164865987a91c#aacgain`

### Build log

https://gist.github.com/jfly/d4bae05f403db731c1d1d8dee877ea3e

I believe this is the most important bit from the logs:

> autoreconf: error: 'configure.ac' is required


### Notify maintainers

@robbinch 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.67, NixOS, 24.05 (Uakari), 24.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/store/lqk88hgqkrpxgyvsy6lq0sfy1whxzcdg-hx7g6qly87bhq1mf53gmy2bx9nr10qm2-nixos-unstable-patched`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/273907
