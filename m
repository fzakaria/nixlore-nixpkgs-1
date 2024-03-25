From: "Airradda" <Airradda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_request:_podman-tui_0.18.0_=E2=86=92_1.0.0?=
Date: Mon, 25 Mar 2024 03:52:44 +0000
Message-ID: <298833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298833
X-GitHub-Login: Airradda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Package name: podman-tui
- Latest released version: [1.0.0](https://github.com/containers/podman-tui/releases/tag/v1.0.0)

- Current version on the unstable channel: 0.18.0
- Current version on the stable/release channel: 0.12.0

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

**Notify maintainers**
- @aaronjheng

-----

I attempted to update this package myself and create a PR, however, there appears to be a major changes to how this package is built that are outside my ability to address. Attempting to build the package after a `nix-update`, both with and without the changes in #279391, results in the following build log:
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
unpacking source archive /nix/store/1rxqhhrl5h99ykd6mf6pf7ywa3r34w2i-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Running phase: buildPhase
Building subPackage .
Building subPackage ./app
Building subPackage ./cmd
Building subPackage ./config
Building subPackage ./pdcs/containers
Building subPackage ./pdcs/images
Building subPackage ./pdcs/networks
Building subPackage ./pdcs/pods
Building subPackage ./pdcs/registry
Building subPackage ./pdcs/sysinfo
Building subPackage ./pdcs/utils
Building subPackage ./pdcs/volumes
Building subPackage ./system
Building subPackage ./ui/containers
Building subPackage ./ui/containers/cntdialogs
Building subPackage ./ui/containers/cntdialogs/vterm
Building subPackage ./ui/dialogs
Building subPackage ./ui/help
Building subPackage ./ui/images
Building subPackage ./ui/images/imgdialogs
Building subPackage ./ui/infobar
Building subPackage ./ui/networks
Building subPackage ./ui/networks/netdialogs
Building subPackage ./ui/pods
Building subPackage ./ui/pods/poddialogs
Building subPackage ./ui/style
Building subPackage ./ui/system
Building subPackage ./ui/system/sysdialogs
Building subPackage ./ui/utils
Building subPackage ./ui/volumes
Building subPackage ./ui/volumes/voldialogs
@nix { "action": "setPhase", "phase": "checkPhase" }
Running phase: checkPhase
time="2024-03-25T03:35:46Z" level=error msg="cannot resolve /home/nixbld: lstat /home: no such file or directory"
FAIL	github.com/containers/podman-tui/ui/containers/cntdialogs	0.032s
FAIL
```-----

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/298833
