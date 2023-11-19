From: "toast003" <toast003@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: vesktop-pnpm-deps
Date: Sun, 19 Nov 2023 14:52:50 +0000
Message-ID: <268517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268517
X-GitHub-Login: toast003
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build vesktop

### Build log
Log had some escape codes for color so I removed them to make it more readable
[https://gist.github.com/toast003/6324de0171370329d77afc65f3141aee](https://gist.github.com/toast003/6324de0171370329d77afc65f3141aee)

### Additional context

Got this error while I was trying to update my flake to `c757e9bd77b16ca2e03c89bf8bc9ecb28e0c06ad`

### Notify maintainers

@getchoo @Scrumplex @vgskye @pluiedev 

### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.11-xanmod1, NixOS, 23.11 (Tapir), 23.11.20231112.e44462d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/store/0y446mjvwzrhv723jh0lpkaz9gw8jzbq-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/268517
