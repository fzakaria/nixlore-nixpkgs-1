From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: grass - db patch is failing on Darwin
Date: Sun, 08 Sep 2024 09:28:20 +0000
Message-ID: <340475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340475
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *grass*

### Build log

```
grass> patching file db/drivers/mysql/db.c
grass> Hunk #1 FAILED at 52.
grass> 1 out of 1 hunk FAILED -- saving rejects to file db/drivers/mysql/db.c.rej
```

### Additional context

Add any other context about the problem here.

### Notify maintainers

@NixOS/geospatial 


---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/340475
