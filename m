From: "Redhawk18" <Redhawk18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgs/gale bad graphics
Date: Thu, 24 Apr 2025 04:00:51 +0000
Message-ID: <401313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401313
X-GitHub-Login: Redhawk18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Please select a version.

### Describe the bug

Mesa fails to load

### Steps to reproduce

03:56:17 [INFO] gale v1.5.6 running on linux
03:56:17 [INFO] connecting to database at /home/redhawk/.local/share/com.kesomannen.gale/data.sqlite3 (exists: true)
03:56:17 [INFO] migrating legacy save data
03:56:17 [INFO] switching thunderstore registry to game lethal-company
03:56:17 [INFO] no cache file found at /home/redhawk/.local/share/com.kesomannen.gale/lethal-company/thunderstore_cache.json
03:56:17 [INFO] fetching packages for lethal-company, write_directly: true
03:56:17 [INFO] setup done in 25.958642ms
03:56:17 [INFO] telemetry is disabled
MESA-LOADER: failed to open dri: /run/opengl-driver/lib/gbm/dri_gbm.so: cannot open shared object file: No such file or directory (search paths /run/opengl-driver/lib/gbm, suffix _gbm)
Failed to create GBM device for DRM node: /dev/dri/renderD128: No such file or directory
03:56:20 [INFO] fetched 44181 packages for lethal-company in 2.79079245s


### Expected behaviour

mesa works

### Screenshots

from that discussion we had before where I said "its gale!"

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.85, NixOS, 24.11 (Vicuna), 24.11.20250421.9684b53`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/yl6bc4g0axk5z4v0lsz8fzpxkc3yv1jl-source`

### Notify maintainers

@TomaSajt 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/401313
