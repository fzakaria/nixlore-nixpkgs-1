From: "fractal-l" <fractal-l@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/kernel: Move some options to boot.kernel
Date: Mon, 03 Mar 2025 15:10:53 +0000
Message-ID: <386747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386747
X-GitHub-Login: fractal-l
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the proposed module

Hello,

I would like to propose moving the following options from `boot` to `boot.kernel` for better organization and clarity:

- `boot.kernelParams` ([search.nixos.org](https://search.nixos.org/options?channel=unstable&query=boot.kernelParams))
- `boot.kernelPatches` ([search.nixos.org](https://search.nixos.org/options?channel=unstable&query=boot.kernelPatches))
- `boot.kernelModules` ([search.nixos.org](https://search.nixos.org/options?channel=unstable&query=boot.kernelModules))
- `boot.kernelPackages` ([search.nixos.org](https://search.nixos.org/options?channel=unstable&query=boot.kernelPackages))

These options are all specifically related to the kernel, and grouping them under `boot.kernel` would make the configuration options more discoverable and logically structured.


### Additional context

**Note:** This is a breaking change

### Notify maintainers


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
GitHub: https://github.com/NixOS/nixpkgs/issues/386747
