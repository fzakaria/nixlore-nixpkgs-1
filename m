From: "griffi-gh" <griffi-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `osu-lazer`: Vulkan (Experimental) fails to initialize
Date: Thu, 07 Nov 2024 20:44:28 +0000
Message-ID: <354320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354320
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Vulkan (Experimental) renderer always fails to initialize while using the `osu-lazer` package (...but works fine with `osu-lazer-bin`)

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run `osu!` built from `osu-lazer`
2. Set the renderer option to "Vulkan (Experimental)" in settings
3. Restart the game, it will reset the renderer to "Automatic (OpenGL)" becuase Vulkan failed to initialize

### Expected behavior
Vulkan renderer should just work (...like in `osu-lazer-bin`)

### Screenshots
![Screenshot_20241107_214315](https://github.com/user-attachments/assets/27570cf8-21d0-4021-8f1b-8e589614da56)

### Additional context
N/A

### Notify maintainers
@gepbird @thiagokokada

### Metadata

---

 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.5-zen1, NixOS, 24.11 (Vicuna), 24.11.20241029.807e915`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.25.0pre20240920_ca3fc169`
 - nixpkgs: `/nix/store/m68ikm8045fj7ys7qvgr608z9l70hh1k-source`

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/354320
