From: "makuru-org" <makuru-org@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: stalwart-mail module needs a rewrite for version 0.7.0
Date: Wed, 10 Apr 2024 16:33:59 +0000
Message-ID: <303156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303156
X-GitHub-Login: makuru-org
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

 The new version of stalwart mail (0.7.0), has changed a lot and the module needs a rewrite for a while now, for example: I have forked nixpkgs, to remove the standard settings, to allow me to make a more complex setting.

 issues I see.
 - No way to disable the default options, in: `services.stalwart-mail.settings`.
 - WebUI is not currently supported
 - The `stalwart-mail` package imports the entire `cargo.lock`.

### Notify maintainers
@happysalada

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/303156
