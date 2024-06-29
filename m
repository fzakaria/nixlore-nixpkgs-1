From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kdenlive: "Cannot find your MLT profiles, please give the path"
Date: Sat, 29 Jun 2024 04:56:14 +0000
Message-ID: <323309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323309
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Confusing message on first run
![image](https://github.com/NixOS/nixpkgs/assets/848000/808c0ed4-a67a-4c22-aa87-d25e5335d5a9)

### Steps To Reproduce
Steps to reproduce the behavior:
1. Start kdenlive

### Expected behavior
No error

### Screenshots
See above

### Additional context
Running from terminal gives the following messages:

```
qt.qpa.plugin: Could not find the Qt platform plugin "wayland" in ""
MESA: warning: Support for this platform is experimental with Xe KMD, bug reports may be ignored.
Could not detect package type, probably default? App dir is "/nix/store/nza2l4sr31bw6clww3vdl644dyc20456-kdenlive-24.05.1/bin"
No LADSPA plugins were found!

Check your LADSPA_PATH environment variable.
profilePath from KdenliveSetting::mltPath:  "/nix/store/b7f98vz0nnglxgml64ifc0kz3kz3ddj3-mlt-7.22.0/share/mlt-7/profiles"
profilePath from appDir/../share:  "/nix/store/nza2l4sr31bw6clww3vdl644dyc20456-kdenlive-24.05.1/share/mlt-7/profiles"
meltPath from KdenliveSetting::meltPath:  "/nix/store/p1g8vgrq1hcv7zvbq8n8y4vh83pwrx11-mlt-7.24.0/bin/melt"
profilePath from KdenliveSetting::mltPath:  "/usr/local/share/mlt-7/profiles"
profilePath from appDir/../share:  "/nix/store/nza2l4sr31bw6clww3vdl644dyc20456-kdenlive-24.05.1/share/mlt-7/profiles"
meltPath from KdenliveSetting::meltPath:  "/nix/store/p1g8vgrq1hcv7zvbq8n8y4vh83pwrx11-mlt-7.24.0/bin/melt"
```

and I should point out, `/nix/store/b7f98vz0nnglxgml64ifc0kz3kz3ddj3-mlt-7.22.0/share/mlt-7/profiles` doesn't even exist

### Notify maintainers
@turion


### Metadata
Tested on Nixpkgs revision 2893f56de08021cffd9b6b6dfc70fd9ccd51eb60 on x86_64-linux

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/323309
