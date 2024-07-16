From: "bydmiller" <bydmiller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `ModuleNotFoundError: No module named 'asyncore'` when using auto-cpufreq
Date: Tue, 16 Jul 2024 22:10:23 +0000
Message-ID: <327754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327754
X-GitHub-Login: bydmiller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When using `auto-cpufreq`, an error occurs: `ModuleNotFoundError: No module named 'asyncore'`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable `auto-cpufreq`

### Expected behavior
The `auto-cpufreq` tool should run without any errors, and the `asyncore` module should be found and used properly.

### Additional context
Additional logs: https://privatebin.net/?86b146232ad1c856#HJJ6dFyoQm3UosFftGsJZEFZt9AgFxiagDkMxdD4dvHy

### Notify maintainers
@adamlwgriffiths 

### Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.9, NixOS, 24.11 (Vicuna), 24.11.20240712.7e7c39e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix Super) 2.22.0pre20240705_1b14f2e`
 - nixpkgs: `/nix/store/qmh8bas1qni03drm0lnjas2azh7h87cn-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/327754
