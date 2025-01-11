From: "tomsrobots" <tomsrobots@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Minimal Plasma setup
Date: Sat, 11 Jan 2025 14:50:52 +0000
Message-ID: <369811.c2585292272@nixpkgs.nixlore.dev>
In-Reply-To: <369811@nixpkgs.nixlore.dev>
References: <369811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369811#issuecomment-2585292272
X-GitHub-Login: tomsrobots
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following flake.lock with older commits builds properly.

```
{
  "nodes": {
    "home-manager": {
      "inputs": {
        "nixpkgs": [
          "nixpkgs"
        ]
      },
      "locked": {
        "lastModified": 1730490306,
        "narHash": "sha256-AvCVDswOUM9D368HxYD25RsSKp+5o0L0/JHADjLoD38=",
        "owner": "nix-community",
        "repo": "home-manager",
        "rev": "1743615b61c7285976f85b303a36cdf88a556503",
        "type": "github"
      },
      "original": {
        "owner": "nix-community",
        "ref": "master",
        "repo": "home-manager",
        "type": "github"
      }
    },

    "nixpkgs": {
      "locked": {
        "lastModified": 1730200266,
        "narHash": "sha256-l253w0XMT8nWHGXuXqyiIC/bMvh1VRszGXgdpQlfhvU=",
        "owner": "nixos",
        "repo": "nixpkgs",
        "rev": "807e9154dcb16384b1b765ebe9cd2bba2ac287fd",
        "type": "github"
      },
      "original": {
        "owner": "nixos",
        "ref": "nixos-unstable",
        "repo": "nixpkgs",
        "type": "github"
      }
    },
    "nixpkgs-stable": {
      "locked": {
        "lastModified": 1735669367,
        "narHash": "sha256-tfYRbFhMOnYaM4ippqqid3BaLOXoFNdImrfBfCp4zn0=",
        "owner": "nixos",
        "repo": "nixpkgs",
        "rev": "edf04b75c13c2ac0e54df5ec5c543e300f76f1c9",
        "type": "github"
      },
      "original": {
        "owner": "nixos",
        "ref": "nixos-24.11",
        "repo": "nixpkgs",
        "type": "github"
      }
    },

    "root": {
      "inputs": {
        "home-manager": "home-manager",
        "nixpkgs": "nixpkgs",
        "nixpkgs-stable": "nixpkgs-stable",
        "rose-pine-hyprcursor": "rose-pine-hyprcursor",
        "stylix": "stylix"
      }
    },

  "root": "root",
  "version": 7
}
```
