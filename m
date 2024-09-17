From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package: go-neb: it's been discontinued
Date: Tue, 17 Sep 2024 21:58:27 +0000
Message-ID: <342663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342663
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if there is some policy around this topic (haven't found it or an template) so going a bit free style.

- Package name: [go-neb](https://github.com/NixOS/nixpkgs/blob/261a20d9080cfc1bd7730c6ab1e1d6491d68cf15/pkgs/applications/networking/instant-messengers/go-neb/default.nix)
- Archived: [2023-06-23](https://github.com/matrix-org/go-neb/commit/3ba3d4600f42d913824ae36cf98d113d6a0d1099)

The go-neb project was archived/discontinued by the developer last year. Currently it seems to work still but with it beeing abandoned sofware i think a removal/marking as insecure or whatever should be considered at some point.

It doesn't look like there are viable forks to switch to. Or i haven't quickly found them.

On a side node there is at least one [prominent](https://github.com/NixOS/infra/blob/51f10849692e56914cd5f344e6fd38812801f14c/build/pluto/prometheus/alertmanager.nix#L75-L135) deployment.


**Notify maintainers**
@mweinelt @maralorn

-----

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/342663
