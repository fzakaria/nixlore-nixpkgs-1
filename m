From: "itsvic-dev" <itsvic-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: Swift-MesonLSP
Date: Fri, 08 Dec 2023 22:22:32 +0000
Message-ID: <273008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273008
X-GitHub-Login: itsvic-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

Swift-MesonLSP is a language server for the Meson build system, used by the [Meson vscode extension](https://marketplace.visualstudio.com/items?itemName=mesonbuild.mesonbuild). It's written in Swift (who would've guessed), and while the extension does automatically download the language server, it appears to require an FHS environment, judging by the most descriptive error, `zsh: no such file or directory: /home/vic/.config/Code/User/globalStorage/mesonbuild.mesonbuild/lsp/Swift-MesonLSP` (the file does indeed exist).

**Metadata**

* homepage URL: https://github.com/JCWasmx86/Swift-MesonLSP
* source URL: https://github.com/JCWasmx86/Swift-MesonLSP
* license: gpl3
* platforms: linux, possibly darwin?

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/273008
