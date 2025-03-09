From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: nest
Date: Sun, 09 Mar 2025 18:28:48 +0000
Message-ID: <388498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388498
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the package

Open source hosting service for Pijul

### Upstream homepage

https://nest.pijul.com/

### Source URL

https://nest.pijul.com/pmeunier/nest

### License

AGPL-3.0

### Platforms

Unknown

### Additional context

From the [original announcement at 2025-03-09 02:29:38Z](https://pijul.zulipchat.com/#narrow/channel/270693-general/topic/Open.20source.20Nest/near/504398713):

> https://nest.pijul.com/pmeunier/nest

> It's alive!

> It doesn't yet have all the features of the currently deployed Nest, but uses a modernised architecture using state-of-the-art frameworks (Axum in the back, Svelte in the front, still Thrussh for SSH).

> Also, Diesel instead of my own thing for asynchronous Postgres, which I had written before "Async Postgres" even existed in Rust.

> Let me know if you can run it.

> Also, Tailwind instead of Bootstrap, which I hope will also appeal to people wanting to contribute graphic design rather than backend/algorithms code.

> My goal with moving to Svelte was also to keep the same super fast backend algorithms, while delegating the JS updates and layout to the front, which I think reduces latency. The architecture for that in the backend is still a little bit fragile as it involves proxying a NodeJS server, so cold renderings (first time you load any page from [nest.pijul.com](http://nest.pijul.com/)) are probably going to be much slower than the current Nest, while I would expect subsequent renders to be dramatically faster (since NodeJS isn't involved at all and we save around 95% of the payload sizes).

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
GitHub: https://github.com/NixOS/nixpkgs/issues/388498
