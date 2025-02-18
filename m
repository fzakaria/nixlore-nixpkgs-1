From: "niccokunzmann" <niccokunzmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_open-web-calendar_1.42_=E2=86=92_1.46?=
Date: Tue, 18 Feb 2025 12:10:14 +0000
Message-ID: <383089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383089
X-GitHub-Login: niccokunzmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Package name

open-web-calendar

### Upstream version

1.46

### Nixpkgs version

1.42

### Changelog

https://open-web-calendar.quelltext.eu/changelog/#v146

### Notify maintainers

Maintainer: @erictapen 

Have a look at the new parameters.

- [ ] https://open-web-calendar.quelltext.eu/host/configure/
- [ ] Use the OWC_SPECIFICATION variable to override the specification to assure that later versions have all parameters present with existing configurations and no uncaught surprises happen during updates
- [ ] Also, if you start it as the PyPI package is started, use `gunicorn`, see below
- [ ] PORT for the port if relevant
- [ ] WORKERS, see `gunicorn -w "$WORKERS" -b "0.0.0.0:$PORT" open_web_calendar.app:app` in `start-service.sh` in `Dockerfile`
- [ ] CACHE_REQUESTED_URLS_FOR_SECONDS
- [ ] Install `open_web_calendar[production]` to install with the fixed versions used in the tests
- [ ] Allow configuring a proxy, see https://open-web-calendar.quelltext.eu/host/configure/#ssrf-protection-with-a-proxy-server, allow `HTTP_PROXY`, `HTTPS_PROXY`, `ALL_PROXY`

See also:
- https://github.com/niccokunzmann/open-web-calendar/issues/649
- [ ] How to create update requests should be written here: https://open-web-calendar.quelltext.eu/dev/maintain/#release-a-new-version if you like me to be able to do anything.

I am available for review and feedback. Thanks for shipping this!

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this package update does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+package+%28update%29%22) or in [Nixpkgs Unstable](https://search.nixos.org/packages?channel=unstable).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%229.needs%3A+package+%28update%29%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/383089
