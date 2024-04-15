From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mastodon-streaming systemd unit templating
Date: Mon, 15 Apr 2024 20:53:12 +0000
Message-ID: <304368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304368
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The Mastodon module should support the systemd unit templating that's provided by upstream at:

- https://github.com/mastodon/mastodon/pull/24751

...and is also described in their documentation at: https://docs.joinmastodon.org/admin/scaling/#streaming . This is also particularly important for those of us that run their web applications in separate virtual machines to our frontend webservers.

### Notify maintainers

@erictapen @happy-river @Izorkin @ghuntley 

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/304368
