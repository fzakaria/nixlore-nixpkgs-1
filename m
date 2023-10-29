From: "folliehiyuki" <folliehiyuki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: codelldb (standalone binary)
Date: Sun, 29 Oct 2023 09:50:43 +0000
Message-ID: <264141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264141
X-GitHub-Login: folliehiyuki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

Debugger program for Rust/C/C++ and others.

**Metadata**

* source URL: https://github.com/vadimcn/codelldb
* license: mit
* platforms: linux, darwin (both x86_64 and aarch64)

**Additional context**

We have [vscode-extensions.vadimcn.vscode-lldb](https://search.nixos.org/packages?channel=unstable&show=vscode-extensions.vadimcn.vscode-lldb&from=0&size=50&sort=relevance&type=packages&query=lldb) in nixpkgs, but it is more suited to be used within VSCode. I'd like to have only `codelldb` binary installed and exposed to PATH, as I use another editor with DAP supported for my programming need.

I also want the VSCode extension to use the external binary from this new package, rather than the built one inside the extension's directory.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/264141
