From: "BuyMyMojo" <BuyMyMojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: godot-mono: Couldn't find a valid ICU package installed on the system
Date: Wed, 26 Mar 2025 08:36:10 +0000
Message-ID: <393332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393332
X-GitHub-Login: BuyMyMojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Unable to launch and use Godot because it crashes on startup

### Steps to reproduce

run `godot`

### Expected behaviour

To open

### Screenshots

_No response_

### Relevant log output
```console
> godot                                                                                                                                                                                117.781s 19:31
Godot Engine v4.4.stable.mono.nixpkgs.4c311cbee - https://godotengine.org
Inconsistent value (1) for DRI_PRIME. Should be < 1 (GPU devices count). Using: 0
OpenGL API 4.6 (Core Profile) Mesa 24.2.8 - Compatibility - Using Device: AMD - AMD Radeon RX 7800 XT (radeonsi, navi32, LLVM 18.1.8, DRM 3.61, 6.13.7)

Process terminated. Couldn't find a valid ICU package installed on the system. Please install libicu (or icu-libs) using your package manager and try again. Alternatively you can set the configuration flag System.Globalization.Invariant to true if you want to run with no globalization support. Please see https://aka.ms/dotnet-missing-libicu for more information.
   at System.Environment.FailFast(System.String)
   at System.Globalization.GlobalizationMode+Settings..cctor()
   at System.Globalization.CultureData.CreateCultureWithInvariantData()
   at System.Globalization.CultureData.get_Invariant()
   at System.Globalization.CultureInfo..cctor()
   at System.Globalization.CompareInfo..cctor()
   at System.CultureAwareComparer..cctor()
   at Internal.Runtime.InteropServices.ComponentActivator..cctor()
   at Internal.Runtime.InteropServices.ComponentActivator.LoadAssemblyAndGetFunctionPointer(IntPtr, IntPtr, IntPtr, IntPtr, IntPtr, IntPtr)
fish: Job 1, 'godot' terminated by signal SIGABRT (Abort)
```
### Additional context

This issue happened for another package a while back:
https://github.com/NixOS/nixpkgs/issues/176260

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.7, NixOS, 24.11 (Vicuna), 24.11.20250323.f0946fa`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos-24.11, nixos-unstable"`
 - nixpkgs: `/nix/store/sr3gj4wcx3kwy0q5gcxl49ja733bqm7b-source`

### Notify maintainers

@shiryel @corngood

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
GitHub: https://github.com/NixOS/nixpkgs/issues/393332
