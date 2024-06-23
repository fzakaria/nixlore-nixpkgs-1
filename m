From: "VeilSilence" <VeilSilence@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gpt4all-cuda: No cuda acceleration
Date: Sun, 23 Jun 2024 09:33:22 +0000
Message-ID: <321928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321928
X-GitHub-Login: VeilSilence
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Greetings.
I'm trying to run gpt4all in cuda acceleration, but there is no option for CUDA acceleration in app.
Launching from terminal give me this error:failed to initialize CUDA: CUDA driver is a stub library

### Steps To Reproduce
Steps to reproduce the behavior:
1. install gpt4all-cuda
2. Settings -> Applictiation->Device
3. In device section, there is only CPU and Auto

### Expected behavior
Cuda device should be detectable.

### Additional context
Exporting `LD_LIBRARY_PATH="/run/opengl-driver/lib"` resolve this issue and gpt4all detect cuda device.

### Notify maintainers
@drupol
@Polygon

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.5-xanmod1, NixOS, 24.11 (Vicuna), 24.11.20240620.d603719`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix Super) 2.22.0pre20240422_5ecd820`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/xfpiyfgf6y30fxk5ngv0cjn474qfr3sj-source
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/321928
