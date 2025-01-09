From: "cherusk" <cherusk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS 24.11 - XMIND not starting - cannot load SWT library
Date: Thu, 09 Jan 2025 10:27:23 +0000
Message-ID: <372332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372332
X-GitHub-Login: cherusk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug


NB: Have not done wrapping or overrides of the package.

When launching XMind, following error occurs. 


```
!MESSAGE Application error
!STACK 1
java.lang.UnsatisfiedLinkError: Could not load SWT library. Reasons:
	/home/user/.xmind/configuration-cathy_linux_64/org.eclipse.osgi/866/0/.cp/libswt-pi-gtk-4623.so: libgthread-2.0.so.0: cannot open shared object file: No such file or directory
	no swt-pi-gtk in java.library.path
	/home/user/.swt/lib/linux/x86_64/libswt-pi-gtk-4623.so: libgthread-2.0.so.0: cannot open shared object file: No such file or directory
	Can't load library: /home/user/.swt/lib/linux/x86_64/libswt-pi-gtk.so
```


## Steps To Reproduce

Steps to reproduce the behavior:

1. install the xmind pkg under 24.11 release
2. run XMind


## Expected behavior

Runs as did in 24.05 release.

## Additional context

Using sway/wayland.

## Metadata


 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.175, NixOS, 24.11 (Vicuna), 24.05`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(matthias): `"nixos-22.11"`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

## Notify maintainers


@michalrus

---
GitHub: https://github.com/NixOS/nixpkgs/issues/372332
