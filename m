From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nixosTests.gitlab
Date: Fri, 01 Nov 2024 19:48:54 +0000
Message-ID: <352963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352963
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixosTests.gitlab` is blocking the `nixos-unstable` channel since the last staging-next merge https://github.com/NixOS/nixpkgs/pull/348827

Log e.g.: https://hydra.nixos.org/build/276947171

At a glance, maybe changes in `pkgs/development/interpreters/ruby` `pkgs/development/ruby-modules`

### Notify maintainers

@globin @yayayayaka (though already notified [in chat](https://matrix.to/#/!kjdutkOsheZdjqYmqp:nixos.org/$Z6BlZ9eFbUrMPvt3_rXdHzgpoveDE8HJFXFwfz1UMzM?via=nixos.org&via=matrix.org&via=nixos.dev))

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/352963
