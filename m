From: "f0rdprefect" <f0rdprefect@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package broken: affine 0.16.0
Date: Tue, 24 Sep 2024 07:57:09 +0000
Message-ID: <344156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344156
X-GitHub-Login: f0rdprefect
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

After the welcome screen I get just a white screen with some error messages:

```
Unexpected Application Error!
Cannot read properties of undefined (reading 'status')
TypeError: Cannot read properties of undefined (reading 'status')
    at G (file://./js/1067.7520c752.js:2930:509808)
    at af (file://./js/npm-react.7166c062.js:9:58409)
    at i (file://./js/npm-react.7166c062.js:9:119367)
    at oF (file://./js/npm-react.7166c062.js:9:99023)
    at file://./js/npm-react.7166c062.js:9:98890
    at oM (file://./js/npm-react.7166c062.js:9:98897)
    at oS (file://./js/npm-react.7166c062.js:9:95649)
    at ow (file://./js/npm-react.7166c062.js:9:94204)
    at E (file://./js/npm-react.7166c062.js:33:1364)
    at T (file://./js/npm-react.7166c062.js:33:1894)
    at file://./js/vendor.68479ded.js:84:96161
    at d (file://./js/vendor.68479ded.js:84:96271)
    at p (file://./js/vendor.68479ded.js:84:96372)
```

### Steps To Reproduce

1. in case already run: `rm -rf ~/.config/AFFiNE`
2. `nix run nixpkgs#affine`
3. click through  welcome screen  

### Expected behavior

Working app


### Additional context

not sure if relevant:wayland / hyprland session. Other Electron apps work fine.

### Notify maintainers
@ri-char , @redyf 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
 - host os: `Linux 6.10.9-zen1, NixOS, 24.11 (Vicuna), 24.11.20240921.9357f4f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.7`
 - nixpkgs: `/nix/store/y6205wq8hxvpqvl8l9d1n9xah01kg0lq-source`

```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/344156
