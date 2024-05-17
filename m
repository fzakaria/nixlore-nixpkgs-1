From: "moleculezz" <moleculezz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: alsa-scarlett-gui can't save configuration state
Date: Fri, 17 May 2024 13:22:18 +0000
Message-ID: <312436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312436
X-GitHub-Login: moleculezz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is an option to save the configuration state that does not work because it tries to run `/usr/sbin/alsactl` which is not located at this path in NixOS

### Steps To Reproduce
1. Open the GUI
2. Go to File -> Save Configuration
3. Enter filename and click save

### Expected behavior
It should save a file to the filesystem with the current configuration state.

@mdorman 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
- host os: `Linux 6.8.9, NixOS, 24.05 (Uakari), 24.05.20240515.33d1e75`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.18.2`
- nixpkgs: `/nix/store/0qd773b63yg8435w8hpm13zqz7iipcbs-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/312436
