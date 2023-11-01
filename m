From: "ShalokShalom" <ShalokShalom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firefox: make KDE File Dialog default on KDE ISO and installation
Date: Wed, 01 Nov 2023 13:01:52 +0000
Message-ID: <264806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264806
X-GitHub-Login: ShalokShalom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Currently, the file dialog of Firefox is always that one from GTK.

I am aware that we have a vanilla-as-possible policy, let users choose their settings themselves, and don't get much in the way with opinionated decisions. 

I argue, that it is the vanilla way, to use the KDE file dialog for the plasma live ISO and the default KDE installation. 

It seems to be a low hanging fruit, with little to no downsides. 

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open Firefox in the default KDE installation. 
2. Download/Upload a file
3. Experience the limited and out-of-place looking file manager from GTK. 🙁 

One issue with the GTK fallback solution is, that it does not save the sort order. And that it lacks resizable preview and different viewing layouts and so on. 

As we implemented Calamares to make NixOS more accessible, is this a request in that direction. 

Better out of the box experience. 🙂 

### Expected behavior

KDE File Dialog shows up. 👍🏻 

### Screenshots

![Screenshot_20231101_134728](https://github.com/NixOS/nixpkgs/assets/6344099/0e884f0a-9200-4888-84d3-a05e8bd4a978)

![Screenshot_20231101_141249](https://github.com/NixOS/nixpkgs/assets/6344099/28de4906-97f6-4d55-b5bc-7d0d96e0f64f)


### Additional context

Enabling that with xdg-desktop-portal(-kde) seems suitable. 

### Notify maintainers

Is there anybody else to notify?

@dotlambda 
@ttuegel 
@nyanloutre

---
GitHub: https://github.com/NixOS/nixpkgs/issues/264806
