From: "madsmtm" <madsmtm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Request: Support building `aflplusplus` on macOS
Date: Tue, 05 Mar 2024 22:38:36 +0000
Message-ID: <293605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293605
X-GitHub-Login: madsmtm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Description of problem

AFL++ is supported on macOS, but it seems like the build steps have not yet been tweaked to work on macOS in Nixpkgs.

Is this something that would be doable?

### Notify maintainers

@ris
@mindavi

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.2.0, macOS 14.2.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.19.3`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/293605
