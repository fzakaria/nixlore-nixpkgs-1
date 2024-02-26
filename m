From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kodi does not detect (and prefer) pipewire unless forced to do so
Date: Mon, 26 Feb 2024 20:56:17 +0000
Message-ID: <291666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291666
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Running `kodi` on its own only detects the pulseaudio audio backend provided by pipewire and not native pipewire. 

### Steps To Reproduce
Steps to reproduce the behavior:
1. enable pipewire
2. run `kodi` 
3. observe in the settings that only a pulseaudio audio backend is available

### Expected behavior
Native pipewire backend should show which it does if kodi is launched as follows:
`KODI_AE_SINK=PIPEWIRE kodi`.

### Screenshots
![kodi](https://github.com/NixOS/nixpkgs/assets/722550/c57c54bc-77f3-4ae7-901d-1d7399ec692c)

### Additional context
See #288843 

### Notify maintainers

@Mynacol 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.6, NixOS, 24.05 (Uakari), 24.05.20240226.8249737`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.19.3`
 - nixpkgs: `/etc/nixPath`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/291666
