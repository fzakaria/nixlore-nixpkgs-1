From: "roeybenarieh" <roeybenarieh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/prometheus: RFC 42
Date: Sat, 28 Jun 2025 00:59:03 +0000
Message-ID: <420665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420665
X-GitHub-Login: roeybenarieh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the proposed module

Hi!
I know Prometheus NixOS module already exists.  
I am having a problem configuring Prometheus with its [tracing configuration](https://prometheus.io/docs/prometheus/latest/configuration/configuration/#tracing_config) since there is no option for that.
Would very much appreciate your help!  
In my opinion, there should be a generic nix to Yaml conversion(via `pkgs.formats.yaml`) when configuring Prometheus. That way, if in the future Prometheus release new configuration options, this module wouldn't need to be updated.

### Additional context

_No response_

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
GitHub: https://github.com/NixOS/nixpkgs/issues/420665
