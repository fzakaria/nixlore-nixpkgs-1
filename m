From: "dyfrgi" <dyfrgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: path-of-building: does not render on Wayland
Date: Thu, 12 Jun 2025 02:04:33 +0000
Message-ID: <416014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416014
X-GitHub-Login: dyfrgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When running pobfrontend in either Niri or labwc embedded in Niri, it does not render anything. All other apps are working normally.

As a workaround, unsetting WAYLAND_DISPLAY makes it use Xwayland instead, which works fine. If this generally doesn't work on Wayland and it's not just something about my setup, perhaps this could be done in the wrapper.

### Steps to reproduce

* Start a niri session
* Start pobfrontend
* Observe that while it logs things during startup, and mousing over things causes a change in the window title (you will need a non-default niri config to see this), the screen is otherwise black

### Expected behaviour

renders the normal UI

### Screenshots

![Image](https://github.com/user-attachments/assets/de2526e4-68af-49d9-9681-c5e170b46b9b)
This is in labwc inside niri, since otherwise there's no interesting decorations.

### Relevant log output

```console
Loading main script...
Unicode support detected
Loading passive tree data for version '3.25'...
Loading passive tree assets...
Loading passive tree sprite data for version '3.25'...
Processing tree...
Startup time: 438 ms
Uniques loaded
Rares loaded
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.12, NixOS, 25.11 (Xantusia), 25.11.20250610.a12f3a9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/h8m56gfzl4qsv5agyq0ldd4imhih3sbp-source`

### Notify maintainers

@K900 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/416014
