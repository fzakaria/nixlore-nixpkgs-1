From: "HawksDarris" <HawksDarris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wemeet: Crash on wayland when camera activated
Date: Thu, 03 Jul 2025 06:46:13 +0000
Message-ID: <421983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421983
X-GitHub-Login: HawksDarris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When the camera is activated on Wayland, the app crashes immediately.

### Steps to reproduce

1. Install wemeet
2. go to camera settings or join a call

### Expected behaviour

The camera input will be visible

### Screenshots

_No response_

### Relevant log output

```console
$ wemeet
wemeet:WemeetSatrt
Failed to create variant from json2025-07-08 12:00:59|139866226613184|xnn.XNNHandleMonitor|xnnhandlemonitor.cpp:35||regist handle,type:0 handle:969112464
2025-07-08 12:00:59|139866226613184|xnn.XNNRTResource|xnnrtresource.cpp:20||the acc thread cnt is 0
2025-07-08 12:00:59|139866226613184|xnn.XNNContext|xnncontext.cpp:99||init xnn context succ
2025-07-08 12:00:59|139866226613184|XNNReg|xnnlayerreg.cpp:866||layer map inited
2025-07-08 12:00:59|139866226613184|xnn.XNNHandleMonitor|xnnhandlemonitor.cpp:35||regist handle,type:0 handle:969113376
2025-07-08 12:00:59|139866226613184|xnn.XNNRTResource|xnnrtresource.cpp:20||the acc thread cnt is 0
2025-07-08 12:00:59|139866226613184|xnn.XNNContext|xnncontext.cpp:99||init xnn context succ
2025-07-08 12:00:59|139866226613184|XNNReg|xnnlayerreg.cpp:866||layer map inited
2025-07-08 12:00:59|139866226613184|xnn.XNNHandleMonitor|xnnhandlemonitor.cpp:35||regist handle,type:0 handle:972235184
2025-07-08 12:00:59|139866226613184|xnn.XNNRTResource|xnnrtresource.cpp:20||the acc thread cnt is 0
2025-07-08 12:00:59|139866226613184|xnn.XNNContext|xnncontext.cpp:99||init xnn context succ
Segmentation fault (core dumped)

```

### Additional context

The camera has no issue on the flatpak package.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.34, NixOS, 25.11 (Xantusia), 25.11.20250627.30e2e28`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/igmrb3hj6wr27ll3nlgjfaawf5jsjvji-source`

### Notify maintainers

@wrvsrx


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
GitHub: https://github.com/NixOS/nixpkgs/issues/421983
