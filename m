From: "lostmsu" <lostmsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [24.11] Merkuro Calendar won't start
Date: Mon, 18 Nov 2024 23:14:54 +0000
Message-ID: <357111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357111
X-GitHub-Login: lostmsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

QmlApplicationEngine failed to load component
qrc:/main.qml:344:26: Type IncidenceInfoDrawer unavailable
qrc:/IncidenceInfoDrawer.qml:111:13: Type IncidenceInfoContents unavailable
qrc:/IncidenceInfoContents.qml:8:1: module "QtLocation" is not installed

## Steps To Reproduce

1. Add `kdePackages.merkuro` to `environment.systemPackages`
2. Run `merkuro-calendar`

## Expected behavior

Calendar starts

## Screenshots

## Additional context

KDE + Wayland

Sounds like some dependency is not declared

## Metadata

## Notify maintainers

@LunNova @mjm @NickCao @ttuegel

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/357111
