From: "aqxa1" <aqxa1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Envision - fails to build profile for WMR with missing dependencies message
Date: Fri, 04 Oct 2024 23:51:00 +0000
Message-ID: <346546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346546
X-GitHub-Login: aqxa1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After installing and enabling the envision module, and launching the application, the WMR profile cannot be built with this error message:
`Missing dependencies:
bc, fmt, fmt-dev, git-lfs, gtest, libepoxy, lz4-dev, tbb
`

and when run from console:
```
Warning (nosuid detection): could not get stat on path /home/clack/.local/share/envision/prefixes/wmr_default
Warning (nosuid detection): could not get stat on path /home/clack/.local/share/envision/prefixes/wmr_default
Warning (nosuid detection): could not get stat on path /home/clack/.local/share/envision/prefixes/lighthouse_default
Warning (nosuid detection): could not get stat on path /home/clack/.local/share/envision/prefixes/wmr_default
Failed to remove path /home/clack/.local/share/envision/basalt/build
Failed to remove path /home/clack/.local/share/envision/monado/build
Failed to remove path /home/clack/.local/share/envision/opencomposite/build

```
The last three lines occur after clicking "Build Profile".

The other profiles seem to build properly, but I don't have the hardware to test those.


### Steps To Reproduce
Steps to reproduce the behavior:
1. Install and enable envision module
2. Launch `envision`
3. Select "WMR - Envision Default" in drop down and click "Build Profile"

### Expected behavior
WMR profile builds successfully

### Notify maintainers
@Pandapip1

### Metadata
  ```
- system: `"x86_64-linux"`
 - host os: `Linux 6.9.12, NixOS, 24.11 (Vicuna), 24.11.20241001.27e30d1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - nixpkgs: `/nix/store/lryfc8mhk1czqsa421di2y5nzz5c3b8m-source`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/346546
