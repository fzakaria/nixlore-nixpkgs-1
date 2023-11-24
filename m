From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] cudaPackages: bump the default 11 -> 12
Date: Fri, 24 Nov 2023 13:27:39 +0000
Message-ID: <269639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269639
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

WIP. Addresses https://github.com/NixOS/nixpkgs/issues/222778

## Things done

- [ ] Check cudnn compatibility
- [ ] Check eval
- [ ] `nixpkgs-review --extra-nixpkgs-config '{ cudaSupport = true; }'`
- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
- [ ] Backport everything except the major version bump itself

@NixOS/cuda-maintainers

### Priorities

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/269639
base-commit: cec578e2b429bf59855063760d668cae355adb6d
