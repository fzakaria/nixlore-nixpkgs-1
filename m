From: "qoh" <qoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: hass-client
Date: Fri, 06 Sep 2024 11:43:10 +0000
Message-ID: <340063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340063
X-GitHub-Login: qoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

*hass-client* is a Python library for connecting to Home Assistant over WebSockets and REST. It's maintained as part of the Music Assistant project.

[It is a missing dependency for the Music Assistant module's *hass* provider](https://github.com/NixOS/nixpkgs/blob/6b80565dadd10c9e90ebbab16cc7ec700f6960f6/pkgs/by-name/mu/music-assistant/providers.nix#L31).
```nix
# music-assistant/providers.nix
hass = [
]; # missing hass-client
```

It is an indirect missing dependency for the *hass_players* provider, because that provider depends on a set up *hass* provider.

**Metadata**

* homepage URL: https://pypi.org/project/hass-client/
* source URL: https://github.com/music-assistant/python-hass-client
* license: asl20
* platforms: all / linux(?)

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/340063
