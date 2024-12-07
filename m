From: "alyraffauf" <alyraffauf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: picard: can't open files due to missing kio
Date: Sat, 07 Dec 2024 21:53:29 +0000
Message-ID: <362946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/362946
X-GitHub-Login: alyraffauf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

When opening file dialog, Picard reports an error `Unable to create KIO worker. Unknown protocol 'file'.`. No files can be viewed or selected.

## Steps To Reproduce

1. Open Picard
2. Click add folder OR add files.
3. Error message shows.

## Expected behavior

Picard should open a working file dialog.

## Screenshots

![image](https://github.com/user-attachments/assets/f111ded4-b4ba-4545-bafb-d300bf45e6a6)

## Additional context

Not sure if this applies to KDE, but it applies to my Hyprland setup.

Fixed by installing libsForQt5.kio / adding to propogatedBuildInputs

## Metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.63, NixOS, 25.05 (Warbler), 25.05.20241203.55d15ad`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/vqhkmj60457j8nrw9vb94ln40rkic1p6-source`
```

## Notify maintainers

@doronbehar 

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/362946
