From: "jceb" <jceb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dmenu-rs: Activate all mainline plugins
Date: Sat, 10 Aug 2024 17:28:20 +0000
Message-ID: <333733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333733
X-GitHub-Login: jceb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @benjaminedwardwebb for packaging dmenu-rs, I'm looking forward to replacing my hand-rolled dmenu with it :+1: I noticed that it's tricky to enable plugins via the nixos configuration. What do you think about activating all mainline plugins by default or ship a dmenu-rs-full package? The key plugin I'm missing is the fuzzy finder.

### Steps To Reproduce

1. install dmenu-rs
2. struggle to customize

### Expected behavior

1. install dmenu-rs
2. be able to use all mainline plugins

### Notify maintainers

 @benjaminedwardwebb

---
GitHub: https://github.com/NixOS/nixpkgs/issues/333733
