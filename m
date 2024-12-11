From: "alexyao2015" <alexyao2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: calibre text to speech not working
Date: Wed, 11 Dec 2024 01:30:38 +0000
Message-ID: <364086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364086
X-GitHub-Login: alexyao2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Text to speech functionality in calibre does not work

## Steps To Reproduce

1. Open book
2. Attempt to use read aloud
3. See error

## Expected behavior

No error

## Additional context

```
ImportError: cannot import name 'QTextToSpeech' from 'qt.core'
```

## Notify maintainers

@kilianar @qubitnano 

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/364086
