From: "Iorvethe" <Iorvethe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: No notification to browse camera on KDE with `kdePackages.kamera` installed
Date: Sat, 06 Jul 2024 17:11:09 +0000
Message-ID: <325077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325077
X-GitHub-Login: Iorvethe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I have a digital camera with pictures I want to import. From I what I understood, I have to install `kdePackages.kamera` to provide a KIO worker that can be used by Dolphin and Gwenview to work with digital cameras.

Once installed, I have a new menu in the system settings (_Disks & Cameras > Digital Camera_) where my camera is seen, and upon clicking the `Test` button, a message with ‘successful connection’ is shown. However, I have no way to access its contents from this settings entry.

And neither can I access it from Dolphin or Gwenview, or at least not obviously. I don’t know if some hidden setting has to be enabled, but from my understanding the camera should be shown as a device automatically.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Have a digital camera that can only be accessed with `gphoto`
2. Install `kdePackages.kamera`
3. Try to access it in Dolphin or Gwenview

### Expected behavior
The camera should be shown as a device, in same way a USB device is shown.

### Additional context
I have installed the package via `home-manager`. Additionally,  I can access the images using DigiKam, but I don’t have much use for it besides importing the pictures and would prefer not installing it.

### Notify maintainers

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.36, NixOS, 24.05 (Uakari), 24.05.20240702.706eef5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`
 - nixpkgs: `/nix/store/0z4i8wyg3ymm7kkb1gk2wyh08x230c6z-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/325077
