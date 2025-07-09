From: "AureliusGemini" <AureliusGemini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Module Request: nixos/jdk_headless
Date: Wed, 09 Jul 2025 12:20:07 +0000
Message-ID: <423763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423763
X-GitHub-Login: AureliusGemini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the proposed module

since `pkgs.jdk` is alias to the latest jdk LTS (_openjdk 21.0.7+6 right now_). why is there no **`pkgs.jdk_headless`**?

### Additional context

im just learning how to integrate my `nixos wsl` jdk to win11 VSC for java project and run minecraft _(rn im running with modrinth app_) _**to see if i can direct java from nixos instaed of win11**_ mixed java versions from oracle and random java 17 jdk. **and when i there is a headless version for numbered jdk pkgs but not the 'pkgs.jdk' so i can make it as a default java in headless version**

### Notify maintainers

@edwtjo @Infinidoge @chayleaf @FliegendeWurst @Infinidoge @tomodachi94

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
GitHub: https://github.com/NixOS/nixpkgs/issues/423763
