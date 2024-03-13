From: "Mastermindaxe" <Mastermindaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: warp-terminal
Date: Wed, 13 Mar 2024 20:06:44 +0000
Message-ID: <295553.c1995620203@nixpkgs.nixlore.dev>
In-Reply-To: <295553@nixpkgs.nixlore.dev>
References: <295553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295553#issuecomment-1995620203
X-GitHub-Login: Mastermindaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running into the same problem. Rev hash: `0ad13a6833440b8e238947e47bea7f11071dc2b2`. The full entry in my flake.lock:
```json
"nixpkgs-unstable": {
  "locked": {
    "lastModified": 1710272261,
    "narHash": "sha256-g0bDwXFmTE7uGDOs9HcJsfLFhH7fOsASbAuOzDC+fhQ=",
    "owner": "NixOS",
    "repo": "nixpkgs",
    "rev": "0ad13a6833440b8e238947e47bea7f11071dc2b2",
    "type": "github"
  },
  "original": {
    "id": "nixpkgs",
    "ref": "nixos-unstable",
    "type": "indirect"
  }
}
```
