From: "jemand771" <jemand771@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vesktop: "your c++ library is too old to run venmic"
Date: Tue, 07 May 2024 18:33:59 +0000
Message-ID: <309897.c2099067124@nixpkgs.nixlore.dev>
In-Reply-To: <309897@nixpkgs.nixlore.dev>
References: <309897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309897#issuecomment-2099067124
X-GitHub-Login: jemand771
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

from my `flake.lock`

```json
    "nixpkgs": {
      "locked": {
        "lastModified": 1714782413,
        "narHash": "sha256-tbg0MEuKaPcUrnmGCu4xiY5F+7LW2+ECPKVAJd2HLwM=",
        "owner": "NixOS",
        "repo": "nixpkgs",
        "rev": "651b4702e27a388f0f18e1b970534162dec09aff",
        "type": "github"
      },
      "original": {
        "owner": "NixOS",
        "ref": "nixos-23.11",
        "repo": "nixpkgs",
        "type": "github"
      }
    },
    "nixpkgs-unstable": {
      "locked": {
        "lastModified": 1714763106,
        "narHash": "sha256-DrDHo74uTycfpAF+/qxZAMlP/Cpe04BVioJb6fdI0YY=",
        "owner": "NixOS",
        "repo": "nixpkgs",
        "rev": "e9be42459999a253a9f92559b1f5b72e1b44c13d",
        "type": "github"
      },
      "original": {
        "owner": "NixOS",
        "ref": "nixos-unstable",
        "repo": "nixpkgs",
        "type": "github"
      }
    }
```
this should be from "a couple of days ago™️", not sure exactly when

for completeness, here's how I defined them (this should be correct):
```nix
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-23.11";
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";
  };
```
