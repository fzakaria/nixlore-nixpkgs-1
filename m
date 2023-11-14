From: "bcc32" <bcc32@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: borgbackup-1.2.6 on x86_64-darwin
Date: Tue, 14 Nov 2023 21:41:47 +0000
Message-ID: <267536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267536
X-GitHub-Login: bcc32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. nix build 'nixpkgs#borgbackup'

### Build log

https://gist.github.com/bcc32/d32b32d2a3b93f09b51b7b2c02eef2ba

I wasn't able to figure out how to prevent `nix log` from outputting escape sequences (even when redirecting to a file), but if there's a good way I'm happy to run it again and provide the output.

### Additional context

This package builds fine on an x86_64-linux box I have.

### Notify maintainers

@dotlambda @globin 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 23.0.0, macOS 10.16`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.1`
 - channels(aaron): `"home-manager-23.05.tar.gz, nixpkgs-23.05-darwin"`
 - channels(root): `"home-manager, nixpkgs-22.05pre382257.2ed5b6b0f5d"`
 - nixpkgs: `/Users/aaron/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/267536
