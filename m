From: "dpk" <dpk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?racket:_doesn=E2=80=99t_run_at_least_on_Aarch64_Darwin_since_at?= =?utf-8?q?_least_8.11?=
Date: Tue, 05 Dec 2023 13:52:03 +0000
Message-ID: <272267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272267
X-GitHub-Login: dpk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`racket-minimal` builds successfully but starting it fails with

```
malformed fasl-object header in petite
malformed boot file petite
```

and then SIGABRT

`racket` itself obviously fails for the same reason.

I’ve tried locally reverting cdff1a0 and d291d63 and the error is the same.

### Notify maintainers

@wegank

### Metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.1.0, macOS 14.1.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.19.2`
 - channels(root): `"nixpkgs"`
 - channels(dpk): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`



Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/272267
