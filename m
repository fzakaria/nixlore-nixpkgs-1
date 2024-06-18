From: "betalars" <betalars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Enhancement: setting powerMangement.enable when generating hardware config on a laptop
Date: Tue, 18 Jun 2024 21:56:57 +0000
Message-ID: <320885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320885
X-GitHub-Login: betalars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the ~~bug~~ Issue

The first thing you read on [the wiki article about laptops](https://wiki.nixos.org/wiki/Laptop) is to enable PowerManagment. 

And I do ask myself:
Could this just be added to the by `nixos-generate-config` on install?

I am sure in some cases you would want this option to be disabled on a laptop. But I feel like most users would want that to just work.

### Additional Context
I am also going to open an issue with the same question over on nixos hardware, because I feel like this might also be a sensible place to enable this option in the background.

### Notify maintainers
@roberth @figsoda  

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/320885
