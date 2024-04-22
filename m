From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: uv: jemalloc error on MacOS x86_64
Date: Mon, 22 Apr 2024 16:25:25 +0000
Message-ID: <306045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306045
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

MacOS x86_64:
```
uv --version
<jemalloc>: Error allocating TSD
```
Should be easy to reproduce on CI with:
```
  doInstallCheck = true;
  installCheckPhase = ''
    $out/bin/uv --version | grep "${version}"
  '';
```
### Notify maintainers

@marsam

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/306045
