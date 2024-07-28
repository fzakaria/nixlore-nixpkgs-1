From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rubygems: binstubs file lock breaking the build of wrapped-ruby
Date: Sun, 28 Jul 2024 15:16:34 +0000
Message-ID: <330673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330673
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Since https://github.com/rubygems/rubygems/pull/7841, rubygems now creates a lock file accompanying the generated binstub, however this breaks the building of our wrapped-ruby.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix build .#mastodon -vL`
```
wrapped-ruby-mastodon-gems> Builder called die: Cannot wrap '/nix/store/hdh9nrwq7s7r75x07mr5622sa7sf8i4s-ruby-3.2.4/bin/bundle.lock' because it is not an executable file
```
### Notify maintainers
@zimbatm @anthonyroussel

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/330673
