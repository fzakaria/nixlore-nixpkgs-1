From: "extrange" <extrange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: azuredatastudio URL not reproducible
Date: Tue, 06 Aug 2024 03:51:42 +0000
Message-ID: <332630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332630
X-GitHub-Login: extrange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`https://azuredatastudio-update.azurewebsites.net/${version}/linux-x64/stable` ignores `version` and always returns the latest package, breaking the build because of the SHA mismatch

### Steps To Reproduce
It might be better to use the links given in their [releases](https://github.com/microsoft/azuredatastudio/releases) page which link directly to the package versions e.g. `https://download.microsoft.com/download/d/6/f/d6f2673f-5240-4605-8e7d-5b6c49d188e8/azuredatastudio-linux-1.48.1.tar.gz`.

### Expected behavior
A clear and concise description of what you expected to happen.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

@Daru-san

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/332630
