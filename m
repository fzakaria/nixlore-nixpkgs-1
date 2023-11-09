From: "Anseryde" <Anseryde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `libsForQt5.xp-pen-deco-01-v2-driver` src url wrong
Date: Thu, 09 Nov 2023 08:02:41 +0000
Message-ID: <266416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266416
X-GitHub-Login: Anseryde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Attempting to install libsForQt5.xp-pen-deco-01-v2-driver gives error:

curl: (22) The requested URL returned error: 404
error: cannot download xp-pen-deco-01-v2-driver-3.2.3.230215-1.tar.gz from any mirror

### Steps To Reproduce
Steps to reproduce the behavior:
1. either modify /etc/nixos/configuration.nix to add the named package or do "nix-shell -p libsForQt5.xp-pen-deco-01-v2-driver" in terminal

### Expected behavior
Package installs sucessfully.

### Screenshots
If applicable, add screenshots to help explain your problem.
![Screenshot_20231109_155706](https://github.com/NixOS/nixpkgs/assets/57579816/fa83e51a-636c-4b0d-9edb-e2b0f465d0c4)

### Additional context
I could be wrong, but it seems that the download link for the xp pen tablet driver was changed by xp pen upstream, and the link used here is now invalid.

### Notify maintainers

 @virchau13

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

``
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.61, NixOS, 23.11 (Tapir), 23.11pre544052.85f1ba3e5167`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/266416
