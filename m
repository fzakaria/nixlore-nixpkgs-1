From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: libretro.beetle-snes (aka mednafen-snes)
Date: Thu, 26 Oct 2023 16:21:53 +0000
Message-ID: <263622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263622
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix-build -A libretro.beetle-snes`

### Build log

Most common error is along the lines of

```
error: 'size_t strlcat(char*, const char*, size_t)' redeclared inline without 'gnu_inline' attribute
```

- libretro.beetle-snes.aarch64-linux: https://hydra.nixos.org/build/239037065
- libretro.beetle-snes.x86_64-linux: https://hydra.nixos.org/build/239206305

### Additional context

Possibly related to glibc update? Can reproduce failure on local x86_64-linux.

### Notify maintainers

@aanderse @edwtjo @MP2E @thiagokokada 

### Metadata

Hydra

---
GitHub: https://github.com/NixOS/nixpkgs/issues/263622
