From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: openscad
Date: Thu, 26 Dec 2024 21:58:18 +0000
Message-ID: <368421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368421
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build *openscad* on unstable

## Build log

Build Log
```
src/FileModule.cc: In member function 'void FileModule::registerUse(std::string, const Location&)':
src/FileModule.cc:68:25: error: 'is_regular' is not a member of 'fs'; did you mean 'is_regular_file'?
   68 |                 if (fs::is_regular(path)) {
      |                         ^~~~~~~~~~
      |                         is_regular_file
````

## Additional context

## Metadata

commit: c8365111999b8e0f268de233ce0e967062d6128c

## Notify maintainers
@bjornfor @gebner

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/368421
