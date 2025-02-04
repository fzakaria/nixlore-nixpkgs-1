From: "bentenjamin" <bentenjamin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: phoenix
Date: Tue, 04 Feb 2025 08:02:46 +0000
Message-ID: <379289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379289
X-GitHub-Login: bentenjamin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the package

Phoenix is a tool to install and update firefox configs and policies. These dramatically increase privacy, security and performance.

While the vision is in line with [Arkenfox](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/ar/arkenfox-userjs/package.nix#L32), the implementation is radically different, as well as tweaking for performance.

### Upstream homepage

https://codeberg.org/celenity/Phoenix/wiki/Home

### Source URL

https://codeberg.org/celenity/Phoenix

### License

GNU GENERAL PUBLIC LICENSE

### Platforms

x86_64-linux, x86_64-darwin

### Additional context

I recently got into configuring my firefox in nix and fell into the config rabbithole. After spending many hours trying to figure out what to do I came across Phoenix by Celenity.
There are many options to configure your firefox settings:

- Firefox gui
- nixos options
- custom user.js file
- https://github.com/arkenfox/user.js
- https://github.com/pyllyukko/user.js
- https://github.com/yokoffing/BetterFox

but besides the already packaged arkenfox, all of them require manual updating and maintaining if you follow their recommendations and customise their base config. While phoenix is a new project it has what I am looking for - security, privacy, performance, considerate research, and convenience.

As per their readme they currently package for:
    Android
    Arch Linux
    Debian (& derivatives...)
    Fedora Linux (39-41)
    macOS
    Ubuntu (& derivatives...)
I took a look at manual installation but it requires manually copying files into root directories. I know that the nix filesystem is structured differently and I don't understand it enough to do the conversion. I would love if this is able to be packaged!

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
GitHub: https://github.com/NixOS/nixpkgs/issues/379289
