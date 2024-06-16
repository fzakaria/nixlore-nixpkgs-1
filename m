From: "kreutzi" <kreutzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Kde Kwin runs on dgpu with nvidia prime offload enabled
Date: Sun, 16 Jun 2024 11:45:48 +0000
Message-ID: <320238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320238
X-GitHub-Login: kreutzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Previously on NixOS, NVIDIA Prime Offload successfully kept my dGPU inactive. However, after reinstalling NixOS, connecting a second monitor causes the window manager (KWin) to switch to the dGPU even though Prime Offload is still enabled.

### Steps To Reproduce
Steps to reproduce the behavior:
1.Install the latest KDE Plasma version.
2.Enable NVIDIA Prime Offload mode.

### Expected behavior
The dGPU should only be used when running nvidia-offload 

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/88722623/8b755bcf-8eb7-4881-b24d-72163f3c5301)


### Metadata


```console
 ❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.4, NixOS, 24.11 (Vicuna), 24.11.20240613.e9ee548`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/qqwr649pc0qprc9lw2fmdsi1km6p7q2h-source`

```

---

---
GitHub: https://github.com/NixOS/nixpkgs/issues/320238
