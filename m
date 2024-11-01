From: "4r7if3x" <4r7if3x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `pip-on-top` GNOME extension doesn't work
Date: Fri, 01 Nov 2024 16:48:44 +0000
Message-ID: <352920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352920
X-GitHub-Login: 4r7if3x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The GNOME extension doesn't do what it's made for.

### Steps To Reproduce

Steps to reproduce the behavior:

1. Install `pip-on-top` GNOME extension via Home-Manager:

    ```nix
    { ... }:

    {
      home.packages = with pkgs; [
        gnomeExtensions.pip-on-top
      ];
    }
    ```

2. Enable the extension.
3. Enable "Show on all workspaces" in the extension settings.
4. Open the web browser, Firefox in my case.
5. Open YouTube and play a video.
6. Change your browser tab.
    - **NOTE:** This too is a problem. Switching Workspaces alone or Changing Windows won't turn on the Picture-in-Picture mode.

### Expected behavior

After following the steps above, the Picture-in-Picture mode of the browser should be automatically turn on and continue to show you the playing video in a pop-up window.

### Notify maintainers

@honnip @Rafostar

### Metadata

```bash
[user@host:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.58, NixOS, 24.11 (Vicuna), 24.11.20241023.2768c7d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.9`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/jsy7c2d1alj2gkxj36h794kk43d5601l-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/352920
