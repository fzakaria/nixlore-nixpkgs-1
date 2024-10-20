From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gpclient refers to /usr/bin/gpservice
Date: Sun, 20 Oct 2024 23:09:27 +0000
Message-ID: <350111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350111
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Error trying to launch GUI.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `gpclient launch-gui`
2. Observe failure

### Expected behavior
Should open GUI

### Screenshots
```
# gpclient launch-gui
[2024-10-20T23:01:11Z INFO  gpclient::cli] gpclient started: 2.3.7 (2024-10-12)
[2024-10-20T23:01:11Z INFO  gpclient::launch_gui] Log file: /home/brian/.local/share/gpclient/gpclient.log
[2024-10-20T23:01:11Z INFO  gpclient::launch_gui] Service exited with status: exit status: 127

# cat /home/brian/.local/share/gpclient/gpclient.log
Error accessing /usr/bin/gpservice: No such file or directory
``

### Additional context
Add any other context about the problem here.

### Notify maintainers

<!--
Please @ people who are in the `meta.maintainers` list of the offending package or module.
If in doubt, check `git blame` for whoever last touched something.
-->

@Binary-Eater 


### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.57, NixOS, 24.11 (Vicuna), 24.11.20241018.4c2fcb0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/riqkpszjqk02bi1wppfg8ip5xvh102qd-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/350111
