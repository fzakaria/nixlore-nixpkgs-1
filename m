From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: cudaPackages.cutlass
Date: Fri, 16 Feb 2024 12:09:07 +0000
Message-ID: <289263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289263
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

Package `cutlass` so downstream expressions like `onnxruntime` don't hard-code them in `let-in`s:

https://github.com/NixOS/nixpkgs/blob/9f80f5f2d189177c0448e1f75cfebd83311e644f/pkgs/development/libraries/onnxruntime/default.nix#L92-L97

Related: https://github.com/NixOS/nixpkgs/issues/224292

**Metadata**

* homepage URL: https://github.com/NVIDIA/cutlass
* source URL:
* license: ...
* platforms: linux, ...

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/289263
