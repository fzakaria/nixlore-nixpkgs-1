From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firefox no WebGL and no audio (both firefox-esr and firefox)
Date: Tue, 05 Dec 2023 14:12:48 +0000
Message-ID: <272269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272269
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Firefox is neither able to play WebGL content nor play audio (nix installed on debian).

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install nix on most recent debian (here WSL is used, both audio and WebGL work when installing firefox-esr via apt-get) via "sudo nix-shell -p firefox-esr"

### Expected behavior
WebGL and audio should play correctly. Also, there seems to be a font issue, since firefox only displays question marks.

### Notify maintainers
@mweinelt 
@lovesegfault 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.133.1-microsoft-standard-WSL2, Debian GNU/Linux, 12 (bookworm), nobuild`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.8.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/root/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/272269
