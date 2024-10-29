From: "tuergeist" <tuergeist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: perl5xxPackages.EmailOutlookMessage: missing dependencies
Date: Tue, 29 Oct 2024 07:31:12 +0000
Message-ID: <352046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352046
X-GitHub-Login: tuergeist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
[perl540Packages.EmailOutlookMessage](https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=EmailOutlookMessage) and [perl538Packages.EmailOutlookMessage](https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=EmailOutlookMessage) do not install dependencies. They cannot be used, when installed in a shell.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Have perl not installed
2. Install one of the above
3. Run `msgconvert`

missing dependency errors occur

### Expected behavior
Dependencies to be managed by the package  in a way the program can be used after installation.

### Notify maintainers

@peterhoeg

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/352046
