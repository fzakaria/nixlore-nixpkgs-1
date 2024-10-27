From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Exodus 24.19.4
Date: Sun, 27 Oct 2024 11:25:43 +0000
Message-ID: <351628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351628
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
This cannot work : (The start menu shortcut cannot launch exodus)
`bash -c "cd \\`dirname %k\\` && ./Exodus %u"`
But I can launch `exodus`

Other bug is black screen this happens at startup or when you do a restore or when you enter your password.
```
Error sending from webFrameMain: 
Error: Render frame was disposed before WebFrameMain could be accessed
    at s.send (node:electron/js2c/browser_init:2:83005)
    at _.send (node:electron/js2c/browser_init:2:69166)
    at f (/nix/store/yvly9w9p5nmfn90ix622s8agjhqhsgwf-exodus-24.19.4/resources/app.asar/src/app/main/index.js:1:180116)
```
### Steps To Reproduce
Install Exodus

### Expected behavior
A clear and concise description of what you expected to happen.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers
@r-ryantm

### Metadata

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/351628
