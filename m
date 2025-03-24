From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: VectorChord
Date: Mon, 24 Mar 2025 10:56:54 +0000
Message-ID: <392680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392680
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the package

> Scalable, fast, and disk-friendly vector search in Postgres, the successor of pgvecto.rs.

### Upstream homepage

https://docs.vectorchord.ai/vectorchord/getting-started/overview.html

### Source URL

https://github.com/tensorchord/VectorChord

### License

AGPLv3/ELv2

### Platforms

x86_64-linux, aarch64-linux

### Additional context

It looks like [Immich is adopting this soon™](https://github.com/immich-app/immich/discussions/17025), so, in order to speed up an eventual update, I'm already going to be making a PR with this package. I'm opening this issue just to make sure no one else starts doing that as well and ends up doing duplicate work.

Note: I'm the maintainer of the pgvecto.rs package in nixpkgs

cc Immich maintainers: @dotlambda @jvanbruegge @Scrumplex @Titaniumtown 

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this package does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+package+%28new%29%22) or in [Nixpkgs Unstable](https://search.nixos.org/packages?channel=unstable).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+label%3A%220.kind%3A+packaging+request%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### For this package's maintainers:


Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/392680
