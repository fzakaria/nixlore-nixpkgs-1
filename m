From: "ferrine" <ferrine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: PyMC Stack
Date: Sat, 03 Feb 2024 10:40:54 +0000
Message-ID: <286040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286040
X-GitHub-Login: ferrine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
I'm keen to add pymc stack to nix and maintain it, what are my next steps?

PyMC Ecosystem

- [ ] pymc-experimental
- [ ] pymc-marketing in https://github.com/NixOS/nixpkgs/pull/296688
- [ ] causalpy
- [ ] nutpie
- [ ] nuts-rs (Rust)

**pymc-experimental**

* homepage URL: https://github.com/pymc-devs/pymc-experimental
* source URL: https://github.com/pymc-devs/pymc-experimental
* license: Apache License, Version 2.0
* platforms: universal

**pymc-marketing**

* homepage URL: https://github.com/pymc-labs/pymc-marketing/
* source URL: https://github.com/pymc-labs/pymc-marketing/
* license: Apache License, Version 2.0
* platforms: universal

**causalpy**

* homepage URL: https://github.com/pymc-labs/CausalPy/
* source URL: https://github.com/pymc-labs/CausalPy/
* license: Apache License, Version 2.0
* platforms: universal

**nutpie**

* homepage URL: https://github.com/pymc-devs/nutpie
* source URL: https://github.com/pymc-devs/nutpie
* license: Apache License, Version 2.0
* platforms: rust supported

**nuts-rs**
* homepage URL: https://github.com/pymc-devs/nuts-rs
* source URL: https://github.com/pymc-devs/nuts-rs
* license: Apache License, Version 2.0
* platforms: rust supported
* Here, probably @aseyboldt can help to set things properly, but going to just use [nix-init](https://github.com/nix-community/nix-init/)


Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/286040
