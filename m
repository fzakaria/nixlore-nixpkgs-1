From: "radek-stasta" <radek-stasta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Multiple hyprland problems after recent update of nixpkgs
Date: Mon, 23 Dec 2024 10:23:58 +0000
Message-ID: <367603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367603
X-GitHub-Login: radek-stasta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

As described here: https://github.com/NixOS/nixpkgs/issues/367385 I am facing hyprpaper problem, that I solved by disabling splash. But now after reboot I noticed more problems in hyprland that I didnt have before. When I start the system for example, I get popup message saying that I should install hyprland-qtutils package, or mouse cursor arrow is for some reason mirrored on desktop or inside some applications. What is happening? Did hyprland changed something? What is the correct config now so it is working? Or is it some kind of bug? Thanks. My current locked versions:
```
"home-manager": {
  "inputs": {
    "nixpkgs": [
      "nixpkgs"
    ]
  },
  "locked": {
    "lastModified": 1734942126,
    "narHash": "sha256-4543MvF57F6lpQYaC0+TkVVgLJvEsIr7LlYdOKYAXnk=",
    "owner": "nix-community",
    "repo": "home-manager",
    "rev": "8bea1a2005c64a8c9c430d0dddb6b2e5db5f6f12",
    "type": "github"
  },
  "original": {
    "owner": "nix-community",
    "repo": "home-manager",
    "type": "github"
  }
},
"nixpkgs": {
  "locked": {
    "lastModified": 1734649271,
    "narHash": "sha256-4EVBRhOjMDuGtMaofAIqzJbg4Ql7Ai0PSeuVZTHjyKQ=",
    "owner": "nixos",
    "repo": "nixpkgs",
    "rev": "d70bd19e0a38ad4790d3913bf08fcbfc9eeca507",
    "type": "github"
  },
  "original": {
    "owner": "nixos",
    "ref": "nixos-unstable",
    "repo": "nixpkgs",
    "type": "github"
  }
}
```
Previously with this, I had no problems:
```
"home-manager": {
  "inputs": {
    "nixpkgs": [
      "nixpkgs"
    ]
  },
  "locked": {
    "lastModified": 1733484277,
    "narHash": "sha256-i5ay20XsvpW91N4URET/nOc0VQWOAd4c4vbqYtcH8Rc=",
    "owner": "nix-community",
    "repo": "home-manager",
    "rev": "d00c6f6d0ad16d598bf7e2956f52c1d9d5de3c3a",
    "type": "github"
  },
  "original": {
    "owner": "nix-community",
    "repo": "home-manager",
    "type": "github"
  }
},
"nixpkgs": {
  "locked": {
    "lastModified": 1733581040,
    "narHash": "sha256-Qn3nPMSopRQJgmvHzVqPcE3I03zJyl8cSbgnnltfFDY=",
    "owner": "nixos",
    "repo": "nixpkgs",
    "rev": "22c3f2cf41a0e70184334a958e6b124fb0ce3e01",
    "type": "github"
  },
  "original": {
    "owner": "nixos",
    "ref": "nixos-unstable",
    "repo": "nixpkgs",
    "type": "github"
  }
},
```
## Steps To Reproduce

Steps to reproduce the behavior:

Update system to current nixpkgs unstable while using hyprland

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.2-zen1, NixOS, 25.05 (Warbler), 25.05.20241219.d70bd19`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/8fwsiv0hd7nw1brkvka0jf1frk3m7qkr-source`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/367603
