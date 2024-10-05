From: "0n-s" <0n-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: fxa
Date: Sat, 05 Oct 2024 15:50:15 +0000
Message-ID: <346692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346692
X-GitHub-Login: 0n-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

Mozilla Accounts Server.

**Metadata**

* homepage URL: https://mozilla.github.io/ecosystem-platform
* source URL: https://github.com/mozilla/fxa
* license: MPL 2.0
* platforms: macOS, Linux, Windows

Probably needs a module as well, owing to how complicated it looks. But even just packaging it looks terribly daunting. Here's a Docker image that seems to have fully done it: https://github.com/jackyzy823/fxa-selfhosting

NB: this is **not** the Firefox Sync server. The account server & sync server are two different things. AFAIK you need both to fully selfhost Firefox Sync.

Also, steps to get Firefox to use your own server (probably could make an automated test with this): https://moz-services-docs.readthedocs.io/en/latest/howtos/run-fxa.html

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/346692
