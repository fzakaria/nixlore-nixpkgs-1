From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: perf list broken after update
Date: Fri, 17 Nov 2023 00:50:37 +0000
Message-ID: <267993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267993
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
```
> perf list >/dev/null && echo ok
ok
> perf list -j
Segmentation fault
```

### Additional context
I am using `linuxPackages_latest.perf` inside WSL. This was working before a `nix flake update`, and if I revert that update, it works again. The working version corresponds to this version of nixkpgs

```
    "nixpkgs": {
      "locked": {
        "lastModified": 1690239167,
        "narHash": "sha256-ql45o9jOLA9L32NmnYm8eXwhEFe36m91x1q6Kad3FLk=",
        "owner": "nixos",
        "repo": "nixpkgs",
        "rev": "d0a7ba022ef00e015aaf87ae14432d8f6662f0c4",
        "type": "github"
      },
      "original": {
        "owner": "nixos",
        "repo": "nixpkgs",
        "type": "github"
      }
    },
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/267993
