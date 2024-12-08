From: "jon-zuka" <jon-zuka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Feature request: Blender Extensions
Date: Sun, 08 Dec 2024 10:47:28 +0000
Message-ID: <363152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363152
X-GitHub-Login: jon-zuka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Project description

I love how vscode can be configured with home-manager and that you can easily fetch extensions that are not included in nixpkgs. Like so:

```
unofficalExtensions = pkgs.vscode-utils.extensionsFromVscodeMarketplace [
    {
      name = "bloc";
      publisher = "felixangelov";
      version = "6.6.6";
      sha256 = "sha256-dHz6eJa1Z1d6kJm/xyBv1Rf0D9ZCLj9H/7qf+Hw3We8=";
    }
]
```

However, for blender, I didn't see such a possibility yet. I hope it will not take too much time to provide such a utility function for blender.

## Metadata

* homepage URL: https://extensions.blender.org/
* license: GPL
* platforms: unix, linux, darwin

---

Note for maintainers: Please tag this issue in your PR.  

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/363152
