From: "griffi-gh" <griffi-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: vscode-extensions.ms-dotnettools.vscode-dotnet-runtime
Date: Fri, 14 Mar 2025 17:49:25 +0000
Message-ID: <389880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389880
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

build `vscode-extensions.ms-dotnettools.vscode-dotnet-runtime`

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

(cannot check rn, hydra 500's at me)

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: builder for '/nix/store/8drgrji5f4p8db1c951bvqlh9r7jah91-vscode-extension-ms-dotnettools-vscode-dotnet-runtime-2.2.8.drv' failed with exit code 1;
       last 6 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/qr70r36ibyr82hxwdz262wlmk5x70cbj-vscode-dotnet-runtime-2.2.8.zip
       > source root is extension
       > setting SOURCE_DATE_EPOCH to timestamp 1739299014 of file "extension/readme.md"
       > Running phase: patchPhase
       > chmod: cannot access '/build/extension/dist/install scripts/dotnet-install.sh': No such file or directory
       For full logs, run 'nix log /nix/store/8drgrji5f4p8db1c951bvqlh9r7jah91-vscode-extension-ms-dotnettools-vscode-dotnet-runtime-2.2.8.drv'.
```

### Additional context

_No response_

### System metadata

fetching path input 'path:/nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.5, NixOS, 25.05 (Warbler), 25.05.20250303.ba487db`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/user/.config/nix/nix.conf:/nix/store/r69wihcprkcvlvd1fr9j5l6b1yzcp6qh-plasma-workspace-6.3.2/etc/xdg/nix/nix.conf:/nix/store/p7d5xqaxcyzfp7kfj02zh0jg1xff26qk-kglobalacceld-6.3.2/etc/xdg/nix/nix.conf:/nix/store/ngwfqia32h85kc9a2dn9g5qnqycd1j37-baloo-6.11.0/etc/xdg/nix/nix.conf:/nix/store/r69wihcprkcvlvd1fr9j5l6b1yzcp6qh-plasma-workspace-6.3.2/etc/xdg/nix/nix.conf:/nix/store/p7d5xqaxcyzfp7kfj02zh0jg1xff26qk-kglobalacceld-6.3.2/etc/xdg/nix/nix.conf:/nix/store/ngwfqia32h85kc9a2dn9g5qnqycd1j37-baloo-6.11.0/etc/xdg/nix/nix.conf:/home/user/.config/kdedefaults/nix/nix.conf:/nix/store/r69wihcprkcvlvd1fr9j5l6b1yzcp6qh-plasma-workspace-6.3.2/etc/xdg/nix/nix.conf:/nix/store/p7d5xqaxcyzfp7kfj02zh0jg1xff26qk-kglobalacceld-6.3.2/etc/xdg/nix/nix.conf:/nix/store/ngwfqia32h85kc9a2dn9g5qnqycd1j37-baloo-6.11.0/etc/xdg/nix/nix.conf:/nix/store/r69wihcprkcvlvd1fr9j5l6b1yzcp6qh-plasma-workspace-6.3.2/etc/xdg/nix/nix.conf:/nix/store/p7d5xqaxcyzfp7kfj02zh0jg1xff26qk-kglobalacceld-6.3.2/etc/xdg/nix/nix.conf:/nix/store/ngwfqia32h85kc9a2dn9g5qnqycd1j37-baloo-6.11.0/etc/xdg/nix/nix.conf:/home/user/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/user/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/user/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/user/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/user/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/zm68nasdmai8qzgzlb55m10mrl93dzqd-lix-2.91.1/share`
 - nixpkgs: `/nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source`

### Notify maintainers

@magnouvean

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/389880
