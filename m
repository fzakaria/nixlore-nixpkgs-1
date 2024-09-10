From: "Steinhagen" <Steinhagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: androidStudioPackages: wrapping warning when opening the application
Date: Tue, 10 Sep 2024 17:55:45 +0000
Message-ID: <341069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341069
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.
Currently the androidStudioPackages.dev package is wrapping bin/studio.sh script. When the application gets started, you get the following warning message:
`The IDE seems to be launched with a script launcher ('bin/studio.sh'). Please consider switching to a native launcher ('bin/studio') for better experience.
`
### Steps To Reproduce
Steps to reproduce the behavior:
1. Install the androidStudioPackages.dev package
2. Launch the application.

### Expected behavior
There shouldn't be any warning when opening the application.

### Screenshots
![image](https://github.com/user-attachments/assets/cad0ef66-ae25-4cc7-84dc-638d200a6b44)

### Additional context
Currently the nixpkg is wrapping the _bin/studio.sh_ instead of _bin/studio_. When doing these modifications, there should be a check done for all android-studio packages since this common is used by all versions.

### Notify maintainers

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/341069
