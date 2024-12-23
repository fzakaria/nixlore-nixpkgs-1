From: "vfosnar" <vfosnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: No way to overwrite / remove engines from searX/NG?
Date: Mon, 23 Dec 2024 13:21:06 +0000
Message-ID: <367641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367641
X-GitHub-Login: vfosnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Hi, I'm trying to limit the default engines in my SearXNG instance, but I can only change configuration of the default ones. The best option so far is to disable all of them one by one by default but that doesn't disable them on the server and still allows users to re-enable them from the UI.

## Expected behavior

Make inheriting default configuration optional or add option to override default lists in SearXNG configuration.

## Screenshots

What I want it to look like (screen from my non-nix server)

![image](https://github.com/user-attachments/assets/fce39a31-c08b-4283-9e9b-57b3664a1c79)

## Notify maintainers

@rnhmjoj @999eagle 

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/367641
