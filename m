From: "robertodr" <robertodr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Failing to install `cudaPackages.nsight_systems`
Date: Thu, 07 Nov 2024 10:10:32 +0000
Message-ID: <354189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354189
X-GitHub-Login: robertodr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I am unable to install `cudaPackages.nsight_systems` with `nix-shell`.

### Steps To Reproduce
Steps to reproduce the behavior:
```
nix-shell -p cudaPackages.nsight_systems
```
I get many of these errors:
```
error: auto-patchelf could not satisfy dependency libboost_timer.so.1.78.0 wanted by /nix/store/b74lvqyq9i4jwyjqk1856j9sh3nzrnyw-nsight_systems-2023.2.3.1004/nsight-systems/2023.2.3/host-linux-x64/libQuiverContainers.so
error: auto-patchelf could not satisfy dependency libboost_program_options.so.1.78.0 wanted by /nix/store/b74lvqyq9i4jwyjqk1856j9sh3nzrnyw-nsight_systems-2023.2.3.1004/nsight-systems/2023.2.3/host-linux-x64/libQuiverContainers.so
error: auto-patchelf could not satisfy dependency libboost_serialization.so.1.78.0 wanted by /nix/store/b74lvqyq9i4jwyjqk1856j9sh3nzrnyw-nsight_systems-2023.2.3.1004/nsight-systems/2023.2.3/host-linux-x64/libQuiverContainers.so
```
I attach the full logs.
[logs.txt](https://github.com/user-attachments/files/17659770/logs.txt)

### Expected behavior
A clear and concise description of what you expected to happen.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/354189
