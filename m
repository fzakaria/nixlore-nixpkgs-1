From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: typo : pythonImportCheck instead of pythonImportsCheck
Date: Mon, 09 Sep 2024 16:18:29 +0000
Message-ID: <340809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340809
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

4 packages have the `pythonImportCheck` attribute, which is a typo for `pythonImportsCheck`

### Steps To Reproduce
Steps to reproduce the behavior:
1. `rg pythonImportCheck`
2. see 4 packages:

```
pkgs/development/python-modules/pyfunctional/default.nix
37:  pythonImportCheck = "pyfunctional";

pkgs/development/python-modules/python-ffmpeg/default.nix
22:  pythonImportCheck = [ "ffmpeg" ];

pkgs/development/python-modules/pyairports/default.nix
22:  pythonImportChecks = [ "pyairports" ];

pkgs/development/python-modules/geoparquet/default.nix
37:  pythonImportCheck = "geoparquet";
```

### Expected behavior

no result

### Notify maintainers

- [ ] pyfunctional & geoparquet: @Sigmanificient
- [ ] python_ffmpeg: @roshaen 
- [ ] pyairports: @cfhammill 

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/340809
