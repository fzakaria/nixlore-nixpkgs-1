From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: morgen
Date: Sun, 14 Jan 2024 09:49:25 +0000
Message-ID: <280893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280893
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *morgen*

### Build log

```
trying https://dl.todesktop.com/210203cqcj00tw1/versions/3.1.6/linux/deb
curl: (22) The requested URL returned error: 500
Warning: Problem : HTTP error. Will retry in 1 seconds. 3 retries left.
curl: (22) The requested URL returned error: 500
Warning: Problem : HTTP error. Will retry in 2 seconds. 2 retries left.
curl: (22) The requested URL returned error: 500
Warning: Problem : HTTP error. Will retry in 4 seconds. 1 retries left.
curl: (22) The requested URL returned error: 500
error: cannot download deb from any mirror
```

### Additional context

As previously mentioned in pull request #274212, the download URL for the deb file appears to be unstable, resulting in a 500 HTTP error code after the release of a new version. In the mentioned pull request, it appeared that this issue had been addressed by todesktop (as highlighted by @mdehollander). Unfortunately, it seems that we are experiencing some misfortune, as the problem has resurfaced once again.

### Notify maintainers
@justanotherariel
@wolfangaukang

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/280893
