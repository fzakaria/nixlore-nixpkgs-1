From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: interpolate src.rev into meta.changelog instead of version
Date: Wed, 27 Mar 2024 22:06:18 +0000
Message-ID: <299597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299597
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in the process of mass checking nixpkgs metadata url, i see a few very common classes of errors:
1. pointing to `blob/${version}` instead of `blob/v${version}`
2. switching from a stable to unstable versioning scheme, and not updating the changelog url
3. using a more precise versioning scheme than the one used upstream for tags.

all of these would be fixed by interpolating `src.rev` (which will be either a commit or tag) instead of `version` (which often uses a nixpkgs-specific format)

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/299597
