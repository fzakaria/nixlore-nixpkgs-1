From: "ASHGOLDOFFICIAL" <ASHGOLDOFFICIAL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: firefox: use GNOME search provider
Date: Thu, 23 May 2024 20:17:50 +0000
Message-ID: <314083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/314083
X-GitHub-Login: ASHGOLDOFFICIAL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I wasn't able to set up Firefox GNOME search provider (maybe it's just me). [It exists](https://searchfox.org/mozilla-central/source/browser/components/shell/search-provider-files).

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set `browser.gnome-search-provider.enabled` to  `true` in `about:config` (at least I think that's what should be done);
2. There's no Firefox search provider in GNOME.

### Expected behavior
There should be some way to enable GNOME search provider in Firefox (I think it should be an option).

### Additional context
There's a [README](https://searchfox.org/mozilla-central/source/browser/components/shell/search-provider-files/README) file that tells how to set it up.

### Notify maintainers
@danth (`programs.firefox` module maintainer)
@mweinelt (Firefox maintainer)

GNOME team:
@bobby285271
@hedning
@jtojnar
@dasj19

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/314083
