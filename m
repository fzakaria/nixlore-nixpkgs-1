From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KDE Plasma - Info Center - Missing `dmidecode`
Date: Wed, 25 Dec 2024 11:32:31 +0000
Message-ID: <368100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368100
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

When trying to get memory information, the info-center complains about missing `dmidecode`.

I checked the relevant file at https://github.com/NixOS/nixpkgs/blob/0db04a84a9986060882d1b169bd2e9e77d966773/pkgs/kde/plasma/kinfocenter/default.nix#L4 and it seems that `dmidecode` is correctly added as an input parameter. I guess the issue is somewhere else.

![image](https://github.com/user-attachments/assets/93af6804-d26a-413b-8075-918d66c30955)

## Describe the bug

## Steps To Reproduce

Steps to reproduce the behavior:

1. ...
2. ...
3. ...

## Expected behavior

## Screenshots

## Additional context

## Metadata

## Notify maintainers

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/368100
