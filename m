From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: thunderbird: no way to disable speech-dispatcher dependency
Date: Sat, 23 Nov 2024 15:07:28 +0000
Message-ID: <358465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358465
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Inspect dependencies of thunderbird-esr and notice speech-dispatcher.

## Expected behavior

The speech dispatcher can be disabled similar to `programs.firefox.wrapperConfig.speechSynthesisSupport = false;`

## Additional context

I suppose it is possible to instead use
```
(thunderbird.override {
  cfg.speechSynthesisSupport = false;
})
```
## Metadata

## Notify maintainers

@lovesegfault @nbp @vcunat

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/358465
