From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jetbrains: intellij idea-community "merge main menu with window title" option is disabled
Date: Fri, 08 Dec 2023 12:18:31 +0000
Message-ID: <272892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272892
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
On NixOS unstable, the "merge main menu with window title" option under "Appearance" is greyed out (disabled) with the error message "This option is not supported for the current Window Manager" displayed:

NixOS Screenshot

![image](https://github.com/NixOS/nixpkgs/assets/5046562/1effff69-a447-48dc-bb0a-3e38c20d69dd)

For comparison, on my openSUSE system, the option is working correctly:

openSUSE Screenshot

![image](https://github.com/NixOS/nixpkgs/assets/5046562/5bcc9249-e125-47c4-9b9f-5a6d731bd015)

Both systems are running Gnome 45 (wayland).

### Steps To Reproduce
Steps to reproduce the behavior:
1. ... Install Gnome 45 NixOS
2. ... Launch a wayland desktop session
3. ... Install `jetbrains.idea-community` 2023.2.3
4. ... Open Settings -> Appearance & Behavior -> Appearance
5. ... Scroll down & observe disabled optioin.

### Expected behavior
Intellij should detect a compatible "window manager" (mutter's xwayland)

### Additional context
N/A

### Notify maintainers

**idea-community maintainers**: @edwtjo @gytis-ivaskevicius @steinybot @AnatolyPopov @tymscar
**mutter maintainers**: @hedning @jtojnar @dasj19 @amaxine @bobby285271

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
 - host os: `Linux 6.1.65, NixOS, 24.05 (Uakari), 24.05.20231204.2c7f3c0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/store/aiv01710wqn2b7hms2253d1cq89kdzh8-source`
```
Intellij About:
```
IntelliJ IDEA 2023.2.3 (Community Edition)
Build #IC-232.10072.27, built on October 11, 2023
Runtime version: 17.0.7+7-nixos amd64
VM: OpenJDK 64-Bit Server VM by JetBrains s.r.o.
Linux 6.1.65
GC: G1 Young Generation, G1 Old Generation
Memory: 2048M
Cores: 8
Registry:
    ide.experimental.ui=true

Non-Bundled Plugins:
    IdeaVIM (2.7.5)
    org.jetbrains.kotlin (232-1.9.21-release-633-IJ10072.27)

Kotlin: 232-1.9.21-release-633-IJ10072.27
Current Desktop: GNOME
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/272892
