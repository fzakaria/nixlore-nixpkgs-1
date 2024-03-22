From: "ParetoOptimalDev" <ParetoOptimalDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add option to disable install kde store/installing addons
Date: Fri, 22 Mar 2024 12:55:28 +0000
Message-ID: <298031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298031
X-GitHub-Login: ParetoOptimalDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

A recent issue where installing a kde global theme resulted in a users home directory being deleted happened:

https://www.bleepingcomputer.com/news/linux/kde-advises-extreme-caution-after-theme-wipes-linux-users-files/

It would be nice to have some option like `services.desktopManager.plasma6.installAddonsFromStore = false` or similar.

Per [Trusting content on the KDE store](https://blog.davidedmundson.co.uk/blog/kde-store-content/), this can be done with:

```
# /etc/xdg/kdeglobals

[KDE Action Restrictions][$i]
ghns=false
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/298031
