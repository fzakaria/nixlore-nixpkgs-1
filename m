From: "bendi-github" <bendi-github@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nheko shows blank window
Date: Wed, 07 Aug 2024 14:25:15 +0000
Message-ID: <333009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333009
X-GitHub-Login: bendi-github
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The program shows a blank gray screen.

### Steps To Reproduce
Steps to reproduce the behavior:
`nix run nixpkgs#nheko`

### Expected behavior
The application displays content

### Screenshots
![image](https://github.com/user-attachments/assets/230f5524-7f6f-4bc7-892b-f3e8a64ef027)


### Additional context
I also tried running the package on another system which uses the stable channel and KDE plasma 6, where it worked flawlessly.
My main machine is flake enabled and utilizes nixpkgs unstable. I run Hypland, but have some parts of plasma installed, because I use dolphin.

Logs:
```
[2024-08-07 16:13:45.979] [ui] [info] Restoring window size 1524x448
[2024-08-07 16:13:45.990] [ui] [info] WebRTC: initialised GStreamer 1.24.3
[2024-08-07 16:13:46.033] [ui] [error] Missing GStreamer elements: pipewiresrc
[2024-08-07 16:13:46.034] [ui] [info] jdenticon plugin not found.
[2024-08-07 16:13:46.112] [qml] [warning] qrc:/resources/qml/Root.qml:14:1: Type Pane unavailable
     Pane {
     ^ (qrc:/resources/qml/Root.qml:14, )
[2024-08-07 16:13:46.112] [qml] [warning] qrc:/qt/qml/org/kde/desktop/Pane.qml:6:1: module "org.kde.kirigami" is not installed
     import org.kde.kirigami as Kirigami
     ^ (qrc:/qt/qml/org/kde/desktop/Pane.qml:6, )
[2024-08-07 16:13:46.114] [ui] [info] starting nheko 0.12.0
[2024-08-07 16:13:46.115] [ui] [info] Unity service available: false
```

### Notify maintainers
@Ekleog @fpletz 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.12-xanmod1, NixOS, 24.11 (Vicuna), 24.11.20240804.cb9a96f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/4cpakzyvfw1rmm9v5i3387x6jd2h1v86-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/333009
