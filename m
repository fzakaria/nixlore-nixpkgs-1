From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_google-chrome_136.0.7103.59_=E2=86=92_136.0.710?= =?utf-8?q?3.113?=
Date: Fri, 16 May 2025 01:52:20 +0000
Message-ID: <407502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407502
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Package name

google-chrome

### Upstream version

136.0.7103.113

### Nixpkgs version

136.0.7103.59

### Changelog

https://chromereleases.googleblog.com/2025/05/stable-channel-update-for-desktop.html and https://chromereleases.googleblog.com/2025/05/stable-channel-update-for-desktop_14.html

### Additional context

The `google-chrome` package has been out-of-date for over 10 days, and is currently on a version that has at least three known security vulnerabilities:
- CVE-2025-4372
- CVE-2025-4664 **(exploited in the wild)**
- CVE-2025-4609

---

This isn't how we can be handling such sensitive packages. For the future, please either be willing and able to maintain it and be timely with security updates, or drop maintainership so that we can mark it as insecure until someone can pick it up again.

### Notify maintainers

@jnsgruk @JohnRTitor 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/407502
