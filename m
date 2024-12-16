From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Linux Hardened Kernel unavailable config options from vanilla trakcing issue
Date: Mon, 16 Dec 2024 21:30:12 +0000
Message-ID: <365700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365700
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Tracking description

The following kernel common-config options have configuration issues on Hardened 6.12 and where lowered to mkDefault on common-config + option on hardened config:

- CONFIG_DRM_PANIC_SCREEN_QR_CODE
- CONFIG_RUST
- CONFIG_SCHED_CLASS_EXT

#### Reference Issue(s)/PR(s)

- #365214

### Follow-up issues/notes

Have to research why the options became unavailable on 6.12 hardened vs vanilla and if any followup change is required

#### Additional context

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/365700
