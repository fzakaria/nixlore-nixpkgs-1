From: "milibopp" <milibopp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: curl: move to hyper backend
Date: Tue, 19 Nov 2024 22:01:21 +0000
Message-ID: <357409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357409
X-GitHub-Login: milibopp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Project description

Hyper and curl are [looking for Linux distributions](https://seanmonstar.com/blog/hyper-in-curl-needs-a-champion/) to ship curl with hyper as an HTTP backend. The work is almost done, but not quite and they want someone (a Linux distro, e.g.) to commit to shipping it.

We already include rustls as an optional dependency for curl. Supporting hyper-ffi seems fairly similar.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/357409
