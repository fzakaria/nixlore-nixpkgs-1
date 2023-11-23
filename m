From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python311Packages.mitsuba3: init at unstable-2023-11-23
Date: Thu, 23 Nov 2023 06:16:50 +0000
Message-ID: <269378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269378
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

I didn't bother introducing the dependencies in separate commits, because these dependencies are only needed for mitsuba itself. Took a bit of patching, but I'm hopeful that we'll work something out with the upstream later

Testing in progress. I'll also need to have a look at the hardware acceleration support.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
- [ ] Tested basic functionality of all binary files (`./result/bin/mitsuba`)
  - [x] cornell box with using the `scalar_rgb` variant, embree turned off

### Priorities

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/269378
base-commit: 2eb4426baa0bb5286eb83c98f684687b1b974d14
