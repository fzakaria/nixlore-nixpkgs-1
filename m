From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zoom-6.2.3.2056: Schedule shows no events
Date: Fri, 11 Oct 2024 08:13:50 +0000
Message-ID: <347874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347874
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Despite having scheduled meetings, no meeting is shown in the schedule or the "Meetings" tab.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create a new meeting
2. Navigate to the Meetings tab to find it
3. No meeting is visible

### Expected behavior
Some events should be visible in the Schedule preview and the Meetings tab.
This should be visible regardless of if Zoom is connected to an external calendar or not.

### Screenshots
![screenshot_2024-10-10_19-38-29_613245871](https://github.com/user-attachments/assets/c29077ca-10ed-40aa-93b5-f6326f902049)
![screenshot_2024-10-10_19-45-21_950365029](https://github.com/user-attachments/assets/be8ca571-170a-4627-b25e-9ff8b87eacd1)


### Additional context
Tested with zoom versions 6.2.2.2028 and 6.2.3.2056 with equal results.
Installed following the [latest Zoom recipe](https://github.com/NixOS/nixpkgs/blob/e39838baaf76f3c4e335c9fcd8d13b67b7deceb9/pkgs/by-name/zo/zoom-us/package.nix)

### Notify maintainers

@danbst @tadfisher

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.7, NixOS, 24.05 (Uakari), 24.05.git.3eb69d65a23bM`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/var/nixpkgs-channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/347874
