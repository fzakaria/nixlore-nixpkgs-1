From: "cmspam" <cmspam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgs.incus (Version 6.1) -- Stopped virtual machines show 'ERROR'
Date: Tue, 14 May 2024 01:26:07 +0000
Message-ID: <311525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311525
X-GitHub-Login: cmspam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
This bugs happens only with incus 6.1 (it is fine with incus LTS)
When a Virtual Machine is stopped, the virtual machine's status shows as "ERROR" and not as "STOPPED"
This means it's not possible to edit the machine with the web UI, and may have other consequences.
This was tested using LVM storage, but it may affect on any storage method.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable incus
2. Set virtualisation.incus.package to pkgs.incus
3. Create a VM
4. Stop the VM
5. Check "incus ls" and notice the status is ERROR
### Expected behavior
When using incus ls, the status should be STOPPED.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
This problem happens only with pkgs.incus and LTS is fine.
This issue does not occur in debian with Incus 6.1, so I can only assume it is nix specific.

### Notify maintainers
@adamcstephens @mkg20001

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/311525
