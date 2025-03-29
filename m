From: "Crdr0122" <Crdr0122@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Module Request: Allow enabling text-input-v3 for electron apps using wayland
Date: Sat, 29 Mar 2025 18:12:54 +0000
Message-ID: <394395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394395
X-GitHub-Login: Crdr0122
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the proposed module

In newer versions of electron, wayland text-input-v3 can be enabled using the ``--ozone-platform-hint=auto --enable-wayland-ime --wayland-text-input-version=3`` flags. The previous two flags can already be enabled by the ``NIXOS_OZONE_WL`` variable, and I propose that another variable can be used to enable v3 separately. This would allow electron apps run natively wayland to use IMEs in certain compositors.


### Additional context

I suggest using a separate variable because for compositors that already supported IMEs in electron wayland before (such as hyprland), v3 might be a downgrade. V3 in electron apps currently doesn't support continuously backspacing all the way, it will get stuck.

### Notify maintainers

@yayayayaka 
@teutat3s 
@TomaSajt 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this module does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+module+%28new%29%22) or in [NixOS Unstable](https://search.nixos.org/options?channel=unstable).
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%229.needs%3A+module+%28new%29%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/394395
