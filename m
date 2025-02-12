From: "racingmars" <racingmars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: open-simh
Date: Wed, 12 Feb 2025 08:19:08 +0000
Message-ID: <381393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381393
X-GitHub-Login: racingmars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the package

The current Nix "simh" package is still using the github.com/simh/simh repository. Unfortunately, a while ago, the primary maintainer of that repository [who is not the original simh author, but establishes simh's presence on GitHub] was upset that the community was leaning toward forking his work due to a portion of the community disagreeing with some behavior he added in the code. To try to prevent this, the maintainer added his own custom terms to the license agreement, making the simh repository no longer a free software license because it prohibits use of his own contributions to the repository in any forks which change his controversial feature. (See https://github.com/simh/simh/blob/master/LICENSE.txt, "Additionally, the following restrictions on the use of this software apply..." beginning on line 32.) The Nix "simh" package still incorrectly lists the license as MIT, though.

The simh community, including the original simh author, created the open-simh fork, which returns to a real free software license, and is managed by a steering committee (which includes the original simh author, who was not the maintainer of the "simh" guthub account) so a single developer can no longer do what the maintainer of the simh GitHub account did..

...which is all a long preface to say:

I suggest Nix either switch the simh package to use the open-simh/simh repository, or create a new open-simh package which uses said repo.

### Upstream homepage

https://opensimh.org/

### Source URL

https://github.com/open-simh/simh

### License

MIT License

### Platforms

x86_64-linux, aarch64-linux, x86_64-darwin, aarch64-darwin

### Additional context

CC @AndersonTorres, maintainer of current simh package.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/381393
