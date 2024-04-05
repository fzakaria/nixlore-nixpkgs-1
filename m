From: "widlarizer" <widlarizer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hneemann digital logic sim white screen
Date: Fri, 05 Apr 2024 13:57:15 +0000
Message-ID: <301849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301849
X-GitHub-Login: widlarizer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The splash renders correctly. The window itself is just white-gray. When I click into it, I see a star pop up in the window title bar, meaning I can control the state of the program, but only the graphics are broken

### Steps To Reproduce
Steps to reproduce the behavior:
`nix-shell -p digital`

### Expected behavior
Visible GUI

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/4919881/0557b106-db16-4b59-acac-997bf3ec1b9a)

### Additional context
WM: sway (wayland)

### Notify maintainers

@Dettorer 

### Metadata

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.23, NixOS, 24.05 (Uakari), 24.05pre604424.d8fe5e6c92d0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(emil): `""`
 - channels(root): `"nixos, unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

---
GitHub: https://github.com/NixOS/nixpkgs/issues/301849
