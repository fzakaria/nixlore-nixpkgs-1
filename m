From: "PhDyellow" <PhDyellow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: r-igraph 2.0.1
Date: Mon, 05 Feb 2024 03:34:38 +0000
Message-ID: <286406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286406
X-GitHub-Login: PhDyellow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

This is an issue rather than a PR because it involves a future version of a package that has only been released recently upstream. Nixpkgs does not have the future version yet.

When r-igraph 2.0.1 hits nixpkgs, it will fail to build. The fix is to add `pkgs.which` to the package dependency.

`pkgs.glpk` will also be needed, but the error produced clearly pointed to the missing package.


### Build log

Here is the unhelpful build error:

```
Error: Neither xml2-config nor pkg-config is available
```

### Additional context

### Notify maintainers
@jbedo 

### Metadata

---
GitHub: https://github.com/NixOS/nixpkgs/issues/286406
