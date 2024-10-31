From: "4r7if3x" <4r7if3x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Linux Mint's Sticky app doesn't re-open after not showing the notes
Date: Thu, 31 Oct 2024 19:26:26 +0000
Message-ID: <352696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352696
X-GitHub-Login: 4r7if3x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The app opened once without showing any of the notes. Once I closed the app, I could not open it again, no errors shown.

### Steps To Reproduce

1. Install the `sticky` package via Home-Manager:

    ```nix
    { ... }:

    {
      home.packages = with pkgs; [
        sticky
      ];
    }
    ```

2. Try to open the app.
3. If opened, see if notes are visible.

### Expected behavior

The app should open when its icon in the launcher is clicked on, or when `sticky` command is ran into the Shell. Once opened, the notes should be visible both detached and inside the main window.

### Notify maintainers

@linsui @bobby285271 @collinss @clefebvre

### Metadata

```bash
[user@host:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.58, NixOS, 24.11 (Vicuna), 24.11.20241023.2768c7d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.9`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/m8u4z9t2q1b3e5j6f0r7w8y2x9c4v6b1-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/352696
