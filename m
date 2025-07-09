From: "Chirunos" <Chirunos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bottles: text missing in graphical windows
Date: Wed, 09 Jul 2025 04:18:22 +0000
Message-ID: <423694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423694
X-GitHub-Login: Chirunos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Text is not visible in any of Bottles' graphical windows.

### Steps to reproduce

1. Run the Bottles GUI
2. Observe lack of text.

### Expected behaviour

Text is visible.

### Screenshots

https://github.com/user-attachments/assets/78e824eb-9faf-43ab-b0bd-b269936d966b

### Relevant log output
```console
(bottles:48731): Gtk-WARNING **: 19:41:23.658: Theme parser warning: style.css:184:3-185:1: Expected ';' at end of block

(bottles:48731): Gtk-WARNING **: 19:41:23.659: Theme parser warning: style-dark.css:23:3-24:1: Expected ';' at end of block
19:41:23 (INFO) Launching with URI: None 
19:41:23 (INFO) [Activate] request received. 
19:41:23 (WARNING) Bottles is only supported within a sandboxed format. Official sources of Bottles are available at: 
19:41:23 (WARNING) https://usebottles.com/download/ 
19:41:23 (WARNING) Please report any issues at: https://github.com/NixOS/nixpkgs/issues 
19:41:23 (INFO) Bottles Started! 

(bottles:48731): Gtk-WARNING **: 19:41:23.797: GtkImage 0x3dae59c0 reported baselines of minimum -2147483648 and natural -2147483648, but sizes of minimum 16 and natural 16. Baselines must be inside the widget size.

(bottles:48731): Gtk-WARNING **: 19:41:23.797: GtkImage 0x3dae2190 reported baselines of minimum -2147483648 and natural -2147483648, but sizes of minimum 16 and natural 16. Baselines must be inside the widget size.

(bottles:48731): Gtk-WARNING **: 19:41:23.797: GtkImage 0x3da2da80 reported baselines of minimum -2147483648 and natural -2147483648, but sizes of minimum 16 and natural 16. Baselines must be inside the widget size.

(bottles:48731): Gtk-WARNING **: 19:41:23.797: GtkImage 0x3da9b6e0 reported baselines of minimum -2147483648 and natural -2147483648, but sizes of minimum 16 and natural 16. Baselines must be inside the widget size.

(bottles:48731): Gtk-WARNING **: 19:41:23.798: GtkImage 0x3db12610 reported baselines of minimum -2147483648 and natural -2147483648, but sizes of minimum 16 and natural 16. Baselines must be inside the widget size.

(bottles:48731): Gtk-WARNING **: 19:41:23.798: GtkImage 0x3db5a230 reported baselines of minimum -2147483648 and natural -2147483648, but sizes of minimum 128 and natural 128. Baselines must be inside the widget size.

(bottles:48731): Gtk-WARNING **: 19:41:23.821: GtkLabel 0x3db5acc0 reported baselines of minimum 1011294 and natural 1011294, but sizes of minimum 513364 and natural 513364. Baselines must be inside the widget size.

(bottles:48731): Adwaita-WARNING **: 19:41:23.823: AdwFloatingSheet 0x3db34cd0 exceeds AdwBreakpointBin height: requested 1011121 px, 619 px available

(bottles:48731): Gtk-WARNING **: 19:41:23.823: GtkLabel 0x3db2cae0 reported baselines of minimum 1011422 and natural 1011422, but sizes of minimum -1160046 and natural -1160046. Baselines must be inside the widget size.

(bottles:48731): Gtk-WARNING **: 19:41:23.823: GtkLabel 0x3db2d920 reported baselines of minimum 1011014 and natural 1011014, but sizes of minimum -149058 and natural -149058. Baselines must be inside the widget size.

(bottles:48731): Gtk-WARNING **: 19:41:23.823: GtkLabel 0x3db2d920 reported baselines of minimum 1008809 and natural 1008809, but sizes of minimum -1165628 and natural -1165628. Baselines must be inside the widget size.

(bottles:48731): Gtk-WARNING **: 19:41:23.824: GtkLabel 0x3db2cae0 reported baselines of minimum 1011713 and natural 1011713, but sizes of minimum -77183 and natural -77183. Baselines must be inside the widget size.

(bottles:48731): Gtk-CRITICAL **: 19:41:23.825: Allocation width too small. Tried to allocate 372x0, but GtkLabel 0x3db2d920 needs at least 843x0.

(bottles:48731): Adwaita-WARNING **: 19:41:23.871: AdwFloatingSheet 0x3db34cd0 exceeds AdwBreakpointBin height: requested 1011121 px, 619 px available
19:41:24 (ERROR) Data file not found. Creating new one. 

(bottles:48731): Gtk-CRITICAL **: 19:41:25.845: Allocation height too small. Tried to allocate 880x26237, but MainWindow 0x3d91f2c0 needs at least 880x1009277.

(bottles:48731): Gtk-CRITICAL **: 19:41:25.845: Allocation height too small. Tried to allocate 880x26237, but AdwDialogHost 0x3d9eeb00 needs at least 880x1009277.

(bottles:48731): Adwaita-WARNING **: 19:41:25.845: AdwFloatingSheet 0x3db34cd0 exceeds AdwBreakpointBin height: requested 1011121 px, 1009277 px available

(bottles:48731): Gtk-CRITICAL **: 19:41:25.845: Allocation height too small. Tried to allocate 880x26237, but MainWindow 0x3d91f2c0 needs at least 880x1009277.

(bottles:48731): Adwaita-WARNING **: 19:41:26.537: AdwFloatingSheet 0x3db34cd0 exceeds AdwBreakpointBin height: requested 1011121 px, 741 px available
19:41:26 (INFO) Performing Bottles checks… 
19:41:26 (INFO) Runners path doesn't exist, creating now. 
19:41:26 (INFO) Runtimes path doesn't exist, creating now. 
19:41:26 (INFO) WineBridge path doesn't exist, creating now. 
19:41:26 (INFO) Bottles path doesn't exist, creating now. 
19:41:26 (INFO) Dxvk path doesn't exist, creating now. 
19:41:26 (INFO) Vkd3d path doesn't exist, creating now. 
19:41:26 (INFO) Nvapi path doesn't exist, creating now. 
19:41:26 (INFO) Templates path doesn't exist, creating now. 
19:41:26 (INFO) Temp path doesn't exist, creating now. 
19:41:26 (INFO) LatencyFleX path doesn't exist, creating now. 

(bottles:48731): Adwaita-WARNING **: 19:41:26.996: AdwFloatingSheet 0x3db34cd0 exceeds AdwBreakpointBin height: requested 1011121 px, 1195 px available
19:41:27 (INFO) Runners found:
	 - sys-wine-10.5
 

(bottles:48731): Gtk-WARNING **: 19:41:27.067: GtkImage 0x3df4c9b0 reported baselines of minimum -2147483648 and natural -2147483648, but sizes of minimum 16 and natural 16. Baselines must be inside the widget size.

(bottles:48731): Gtk-WARNING **: 19:41:27.067: GtkImage 0x3dc330b0 reported baselines of minimum -2147483648 and natural -2147483648, but sizes of minimum 320 and natural 320. Baselines must be inside the widget size.

(bottles:48731): Gtk-WARNING **: 19:41:27.068: GtkImage 0x3df9e8d0 reported baselines of minimum -2147483648 and natural -2147483648, but sizes of minimum 128 and natural 128. Baselines must be inside the widget size.

(bottles:48731): Gtk-WARNING **: 19:41:27.068: GtkLabel 0x3df625c0 reported baselines of minimum 0 and natural 0, but sizes of minimum -1506253 and natural -1506253. Baselines must be inside the widget size.

(bottles:48731): Gtk-WARNING **: 19:41:27.068: GtkLabel 0x3db224d0 reported baselines of minimum 24 and natural 24, but sizes of minimum -489024 and natural -489024. Baselines must be inside the widget size.

(bottles:48731): Gtk-WARNING **: 19:41:27.068: GtkLabel 0x3df625c0 reported baselines of minimum 0 and natural 0, but sizes of minimum -1506191 and natural -1506191. Baselines must be inside the widget size.

(bottles:48731): Gtk-WARNING **: 19:41:27.068: GtkLabel 0x3dfa95b0 reported baselines of minimum 1015256 and natural 1015256, but sizes of minimum -1739722 and natural -1739722. Baselines must be inside the widget size.
19:41:27 (WARNING) Library file not found, creating new one 
19:41:27 (INFO) Library saved 

(bottles:48731): Gtk-WARNING **: 19:41:27.133: GtkImage 0x3daace80 reported baselines of minimum -2147483648 and natural -2147483648, but sizes of minimum 16 and natural 16. Baselines must be inside the widget size.

(bottles:48731): Gtk-WARNING **: 19:41:27.133: GtkImage 0x3e5c7370 reported baselines of minimum -2147483648 and natural -2147483648, but sizes of minimum 16 and natural 16. Baselines must be inside the widget size.

(bottles:48731): Gtk-WARNING **: 19:41:27.133: GtkImage 0x3e5e6c20 reported baselines of minimum -2147483648 and natural -2147483648, but sizes of minimum 16 and natural 16. Baselines must be inside the widget size.

(bottles:48731): Gtk-WARNING **: 19:41:27.133: GtkImage 0x3db8fd20 reported baselines of minimum -2147483648 and natural -2147483648, but sizes of minimum 16 and natural 16. Baselines must be inside the widget size.

(bottles:48731): Gtk-WARNING **: 19:41:27.133: GtkImage 0x3e5f85c0 reported baselines of minimum -2147483648 and natural -2147483648, but sizes of minimum 16 and natural 16. Baselines must be inside the widget size.

(bottles:48731): Gtk-WARNING **: 19:41:27.133: GtkImage 0x3dae3f10 reported baselines of minimum -2147483648 and natural -2147483648, but sizes of minimum 16 and natural 16. Baselines must be inside the widget size.

(bottles:48731): Gtk-WARNING **: 19:41:27.133: GtkImage 0x3e5214f0 reported baselines of minimum -2147483648 and natural -2147483648, but sizes of minimum 128 and natural 128. Baselines must be inside the widget size.

(bottles:48731): Gtk-WARNING **: 19:41:27.134: GtkImage 0x3e576e00 reported baselines of minimum -2147483648 and natural -2147483648, but sizes of minimum 128 and natural 128. Baselines must be inside the widget size.

(bottles:48731): Gtk-WARNING **: 19:41:27.134: GtkImage 0x3e5b3b80 reported baselines of minimum -2147483648 and natural -2147483648, but sizes of minimum 16 and natural 16. Baselines must be inside the widget size.

(bottles:48731): Gtk-WARNING **: 19:41:27.134: GtkImage 0x3e5dea80 reported baselines of minimum -2147483648 and natural -2147483648, but sizes of minimum 16 and natural 16. Baselines must be inside the widget size.

(bottles:48731): Gtk-WARNING **: 19:41:27.134: GtkImage 0x3e170810 reported baselines of minimum -2147483648 and natural -2147483648, but sizes of minimum 16 and natural 16. Baselines must be inside the widget size.

(bottles:48731): Gtk-WARNING **: 19:41:27.134: GtkImage 0x3e1c3530 reported baselines of minimum -2147483648 and natural -2147483648, but sizes of minimum 16 and natural 16. Baselines must be inside the widget size.

(bottles:48731): Gtk-WARNING **: 19:41:27.134: GtkImage 0x3e1c6c10 reported baselines of minimum -2147483648 and natural -2147483648, but sizes of minimum 16 and natural 16. Baselines must be inside the widget size.

(bottles:48731): Gtk-WARNING **: 19:41:27.134: GtkImage 0x3e5a07a0 reported baselines of minimum -2147483648 and natural -2147483648, but sizes of minimum 16 and natural 16. Baselines must be inside the widget size.

(bottles:48731): Gtk-WARNING **: 19:41:27.134: GtkImage 0x3e5a2550 reported baselines of minimum -2147483648 and natural -2147483648, but sizes of minimum 16 and natural 16. Baselines must be inside the widget size.

(bottles:48731): Gtk-WARNING **: 19:41:27.134: GtkImage 0x3e5a6390 reported baselines of minimum -2147483648 and natural -2147483648, but sizes of minimum 16 and natural 16. Baselines must be inside the widget size.

(bottles:48731): Gtk-WARNING **: 19:41:27.135: GtkImage 0x3e544700 reported baselines of minimum -2147483648 and natural -2147483648, but sizes of minimum 16 and natural 16. Baselines must be inside the widget size.

(bottles:48731): Gtk-WARNING **: 19:41:27.135: GtkImage 0x3e548280 reported baselines of minimum -2147483648 and natural -2147483648, but sizes of minimum 16 and natural 16. Baselines must be inside the widget size.

(bottles:48731): Gtk-WARNING **: 19:41:27.135: GtkImage 0x3e549d70 reported baselines of minimum -2147483648 and natural -2147483648, but sizes of minimum 16 and natural 16. Baselines must be inside the widget size.

(bottles:48731): Gtk-WARNING **: 19:41:27.135: GtkImage 0x3e5a92f0 reported baselines of minimum -2147483648 and natural -2147483648, but sizes of minimum 16 and natural 16. Baselines must be inside the widget size.

(bottles:48731): Gtk-WARNING **: 19:41:27.135: GtkImage 0x3e5ab000 reported baselines of minimum -2147483648 and natural -2147483648, but sizes of minimum 16 and natural 16. Baselines must be inside the widget size.

(bottles:48731): Gtk-WARNING **: 19:41:27.135: GtkImage 0x3e5acef0 reported baselines of minimum -2147483648 and natural -2147483648, but sizes of minimum 16 and natural 16. Baselines must be inside the widget size.

(bottles:48731): Gtk-WARNING **: 19:41:27.135: GtkImage 0x3e558f70 reported baselines of minimum -2147483648 and natural -2147483648, but sizes of minimum 128 and natural 128. Baselines must be inside the widget size.

(bottles:48731): Gtk-WARNING **: 19:41:27.135: GtkLabel 0x3e55ad40 reported baselines of minimum 1022204 and natural 1022204, but sizes of minimum -1140972 and natural -1140972. Baselines must be inside the widget size.

(bottles:48731): Gtk-WARNING **: 19:41:27.136: GtkLabel 0x3e55ad40 reported baselines of minimum 1022204 and natural 1022204, but sizes of minimum -1134338 and natural -1134338. Baselines must be inside the widget size.

(bottles:48731): Gtk-WARNING **: 19:41:27.136: GtkLabel 0x3e578d20 reported baselines of minimum 1022109 and natural 1022109, but sizes of minimum -865606 and natural -865606. Baselines must be inside the widget size.

(bottles:48731): Gtk-WARNING **: 19:41:27.139: GtkLabel 0x3df98590 reported baselines of minimum 1015236 and natural 1015236, but sizes of minimum -1532854 and natural -1532854. Baselines must be inside the widget size.

(bottles:48731): Gtk-WARNING **: 19:41:27.140: GtkLabel 0x3db224d0 reported baselines of minimum 1011481 and natural 1011481, but sizes of minimum -433915 and natural -433915. Baselines must be inside the widget size.

(bottles:48731): Gtk-CRITICAL **: 19:41:27.140: Allocation width too small. Tried to allocate 550x3703430, but GtkBox 0x3df5c5e0 needs at least 1164x3703430.

(bottles:48731): Gtk-CRITICAL **: 19:41:27.140: Allocation width too small. Tried to allocate 526x3703358, but AdwClamp 0x3df8c240 needs at least 1140x3703358.

(bottles:48731): Gtk-CRITICAL **: 19:41:27.140: Allocation width too small. Tried to allocate 502x3703358, but GtkBox 0x3df5d020 needs at least 1140x3703358.

(bottles:48731): Gtk-WARNING **: 19:41:27.141: GtkLabel 0x3df615f0 reported baselines of minimum 1017188 and natural 1017188, but sizes of minimum -246652 and natural -246652. Baselines must be inside the widget size.

(bottles:48731): Gtk-WARNING **: 19:41:27.141: GtkLabel 0x3df625c0 reported baselines of minimum 1017174 and natural 1017174, but sizes of minimum 44461 and natural 44461. Baselines must be inside the widget size.

(bottles:48731): Gtk-WARNING **: 19:41:27.141: GtkLabel 0x3df9f750 reported baselines of minimum 1015285 and natural 1015285, but sizes of minimum -250508 and natural -250508. Baselines must be inside the widget size.

(bottles:48731): Gtk-WARNING **: 19:41:27.142: GtkImage 0x3df4b010 reported baselines of minimum -2147483648 and natural -2147483648, but sizes of minimum 16 and natural 16. Baselines must be inside the widget size.
19:41:27 (INFO) Catalog installers loaded 
19:41:27 (INFO) Catalog dependencies loaded 
19:41:28 (INFO) Catalog components loaded
```
### Additional context

Bottles version 51.17 (`bottles -v`).

The behavior is not present in version 51.21 of the [Flathub flatpak](https://flathub.org/apps/com.usebottles.bottles).

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.0-63-generic, Linux Mint, 22.1 (Xia), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/caflilr6s25zpmanjayzp91nkc711b98-nixpkgs/nixpkgs`

### Notify maintainers

@psydvl @SCOTT-HAMILTON @Gliczy @XBagon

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
GitHub: https://github.com/NixOS/nixpkgs/issues/423694
