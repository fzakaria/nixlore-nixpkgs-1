From: "Freed-Wu" <Freed-Wu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kdeconnect: Library import requires a version
Date: Tue, 03 Dec 2024 13:21:58 +0000
Message-ID: <361448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361448
X-GitHub-Login: Freed-Wu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug
```
file:///nix/store/sqgnmj8f0mcr7v2krhg7ssv0h81vw52p-kdeconnect-kde-24.08.3/share/plasma/plasmoids/org.kde.kdeconnect/contents/ui/main.qml: Library import requires a version

file:///nix/store/sqgnmj8f0mcr7v2krhg7ssv0h81vw52p-kdeconnect-kde-24.08.3/share/plasma/plasmoids/org.kde.kdeconnect/contents/ui/main.qml:8:31: Library import requires a version

file:///nix/store/sqgnmj8f0mcr7v2krhg7ssv0h81vw52p-kdeconnect-kde-24.08.3/share/plasma/plasmoids/org.kde.kdeconnect/contents/ui/main.qml: Library import requires a version

file:///nix/store/sqgnmj8f0mcr7v2krhg7ssv0h81vw52p-kdeconnect-kde-24.08.3/share/plasma/plasmoids/org.kde.kdeconnect/contents/ui/main.qml: Library import requires a version

file:///nix/store/sqgnmj8f0mcr7v2krhg7ssv0h81vw52p-kdeconnect-kde-24.08.3/share/plasma/plasmoids/org.kde.kdeconnect/contents/ui/main.qml: Library import requires a version

file:///nix/store/sqgnmj8f0mcr7v2krhg7ssv0h81vw52p-kdeconnect-kde-24.08.3/share/plasma/plasmoids/org.kde.kdeconnect/contents/ui/main.qml:12:28: Library import requires a version

file:///nix/store/sqgnmj8f0mcr7v2krhg7ssv0h81vw52p-kdeconnect-kde-24.08.3/share/plasma/plasmoids/org.kde.kdeconnect/contents/ui/main.qml:13:26: Library import requires a version
```
## Steps To Reproduce

Install kdePackages.kdeconnect-kde

## Expected behavior

Work

## Screenshots

![Screenshot_20241203_211854](https://github.com/user-attachments/assets/f3d427e1-c4e1-4f15-9860-32558aa65b3a)

## Additional context

## Metadata

- system: `"x86_64-linux"`
- host os: `Linux 6.12.1, NixOS, 25.05 (Warbler), 25.05beta714768.ac35b104800b`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.24.10`
- channels(wzy): `"json-c-0.16, librime-1.8.5"`
- channels(root): `"nixos"`
- nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

## Notify maintainers

---

Note for maintainers: Please tag this issue in your PR.

last modifier: @K900

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/361448
