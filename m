From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: linkding
Date: Fri, 13 Sep 2024 20:35:55 +0000
Message-ID: <341665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341665
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

From the [project](https://github.com/sissbruecker/linkding):

>  Self-hosted bookmark manager that is designed be to be minimal, fast, and easy to set up using Docker.

**Metadata**

* source URL: https://github.com/sissbruecker/linkding
* demo URL: https://demo.linkding.link/
* license: MIT
* platforms: all

Ideally this should come with all the standard service option and defaults:

```
{
  service.linkding = {
    enable = false;
    group = "linkding"; // With `user` to isolate it from the rest of the system
    package = pkgs.linkding; // To enable overriding build parameters
    port = 9090; // To be be able to reference in e.g. reverse proxy, and to be able to change to avoid clashing with other services
    user = "linkding";
  };
}
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/341665
