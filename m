From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib.attrsets.matchAttrTag: init
Date: Mon, 15 Apr 2024 17:18:16 +0000
Message-ID: <304328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304328
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

As suggested in https://github.com/NixOS/nixpkgs/pull/284551#pullrequestreview-1961816244, this is a useful utility function for working with values from `lib.types.attrTag`:

```
lib.matchAttrTag "my.option" value.my.option {
  tag1 = tagValue: "Tag1: ${tagValue}";
  tag2 = tagValue: "Tag2: ${tagValue}";
}
```

This was written in [Nix Hour 68](https://www.youtube.com/watch?v=Y6epvlDxrCQ&list=PLyzwHTVJlRc8yjlx4VR4LU5A5O44og9in&index=1)

Ping @roberth

## Things done

- [x] Add documentation
- [x] Add tests
- [ ] Update `lib.types.attrTag` docs to mention this function

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/304328
base-commit: fc69edccf533e2731ab8850c59482907e0d4fc28
