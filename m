From: "weitzj" <weitzj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: powerpipe
Date: Tue, 30 Apr 2024 11:23:12 +0000
Message-ID: <307970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307970
X-GitHub-Login: weitzj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**powerpipe**

Dynamically query your cloud, code, logs & more with SQL

This project is related to the already packaged steampipe project.

steampipe will be split up in 3 projects:

- steampipe
- powerpipe
- flowpipe

This issue tracks integrating powerpipe

**Metadata**

* platforms:  linux, darwin,
*  arch: amd64, arm64

```
  meta = {
    changelog = "https://github.com/turbot/powerpipe/blob/v${version}/CHANGELOG.md";
    description = "Dynamically query your cloud, code, logs & more with SQL";
    homepage = "https://powerpipe.io/";
    license = lib.licenses.agpl3Only;
    mainProgram = "powerpipe";
    maintainers = with lib.maintainers; [ weitzj ];
  };
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/307970
