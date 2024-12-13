From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Package_request:_=CE=BCBMSC?=
Date: Fri, 13 Dec 2024 06:26:35 +0000
Message-ID: <364810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364810
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Project description

A Be-Music Source (BMS) creator and editor with graphical user interface.

I can build the application locally (after tweaking the vbproj file a bit due to file system case sensitivity) using

```shell
msbuild -p:RestorePackagesConfig=true -t:restore
msbuild -t:build
```

However, there are two problems:

- I doubt `fetch-deps` script would work because I cannot use `dotnet` CLI to restore the dependencies.
- Mono cannot run the resultant exe, reporting `The entry point method could not be loaded due to Could not load file or assembly 'Microsoft.VisualBasic, Version=10.0.0.0, Culture=neutral, PublicKeyToken=b03f5f7f11d50a3a' or one of its dependencies.`.

## Metadata

* homepage URL: https://github.com/zardoru/iBMSC
* source URL: https://github.com/zardoru/iBMSC
* license: not specified
* platforms: unix

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/364810
