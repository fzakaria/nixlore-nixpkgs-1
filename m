From: "pimeys" <pimeys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firefox cannot play flac files
Date: Wed, 27 Mar 2024 16:12:23 +0000
Message-ID: <299530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299530
X-GitHub-Login: pimeys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Open up a new instance of Firefox (nixos unstable, 124.0.1), and load a flac file for playing. The browser gives an error for unknown media type. Streaming services, such as plex, will transcode the music for Firefox to be able to play it, and jellyfin cannot start streaming flac files due to missing support for the format.

This has worked before, and it works with the official nightly appimage from Mozilla.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Start the browser
2. Load a flac file
3. Witness an error happening

### Expected behavior
The browser should play the file as-is.

### Screenshots

![image](https://github.com/NixOS/nixpkgs/assets/34967/bee7566d-0039-4bf3-8a99-d9467e200125)

### Notify maintainers

@lovesegfault @hexa

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.1, NixOS, 24.05 (Uakari), 24.05.20240323.44d0940`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/amxd2p02wx78nyaa4bkb0hjvgwhz1dq7-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/299530
