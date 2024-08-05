From: "Marven11" <Marven11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: vscode-extensions.nimlang.nimlang
Date: Mon, 05 Aug 2024 06:24:58 +0000
Message-ID: <332411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332411
X-GitHub-Login: Marven11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

The official VSCode plugin of nim programming language, marked as `nimlang.nimlang` in vscode

**Metadata**

* homepage URL: https://marketplace.visualstudio.com/items?itemName=nimlang.nimlang
* source URL: https://github.com/nim-lang/vscode-nim
* license: mit
* platforms: unix, linux, darwin, ...

---

Add a :+1: [reaction] to [issues you find important].

`buildVscodeMarketplaceExtension` works great in my config.

```nix
nimlang.nimlang = vscode-utils.buildVscodeMarketplaceExtension {
  mktplcRef = {
    name = "nimlang";
    publisher = "nimlang";
    version = "1.0.0";
    hash = "sha256-U/b2ID5uCuKHhsfvYjTt9rSnpmoLPF5gb4KFG5M5t90=";
  };
};

---
GitHub: https://github.com/NixOS/nixpkgs/issues/332411
