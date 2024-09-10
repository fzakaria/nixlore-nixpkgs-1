From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rofi-screenshot: awk: command not found
Date: Tue, 10 Sep 2024 01:28:11 +0000
Message-ID: <340898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340898
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce
Steps to reproduce the behavior:
1. nix-shell -p rofi-screenshot --run rofi-screenshot
2. Select: top option Region -> Clip
3. Select region.

Note error is displayed.

### Expected behavior

Region should be copied to clipboard.

### Screenshots

```
Failed to detect a compositor, OpenGL hardware-acceleration disabled...
/nix/store/5r3cian2222x2n95bggbamg5jn24sr6i-ffcast-2.5.1/bin/.ffcast-wrapped: line 143: awk: command not found
/nix/store/5r3cian2222x2n95bggbamg5jn24sr6i-ffcast-2.5.1/bin/.ffcast-wrapped:465: ERR: PIPESTATUS: 1  BASH_COMMAND: read rect_{x,y,X,Y}
xclip: /tmp/screenshot_clip.png: No such file or directory
rm: cannot remove '/tmp/screenshot_clip.png': No such file or directory
```

### Notify maintainers

@zopieux 


### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
at 11:26:20 ❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.44, NixOS, 24.05 (Uakari), 24.05.20240805.883180e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(brian): `""`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/store/79j6vc975md1w3f2fgli3xw657zyxxyc-source`

```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/340898
