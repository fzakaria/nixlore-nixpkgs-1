From: "Britin123x" <Britin123x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: uv
Date: Thu, 13 Mar 2025 00:10:05 +0000
Message-ID: <389392.c2719394897@nixpkgs.nixlore.dev>
In-Reply-To: <389392@nixpkgs.nixlore.dev>
References: <389392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389392#issuecomment-2719394897
X-GitHub-Login: Britin123x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried opening the link myself and it was able to open just fine, though sporadic network instability has been an issue on this system. 

Here is the nixpkgs information from my flake.lock file and nixpkgs-lib, if that is at all useful.
```
    "nixpkgs": {
      "locked": {
        "lastModified": 1741822132,
        "narHash": "sha256-rf5jdBkpajfNp4fbzG/8MkrK/wl7IHall3Xgz8MA6bw=",
        "owner": "nixos",
        "repo": "nixpkgs",
        "rev": "f420716369ed97a3cf2034f16b449850f3e9036e",
        "type": "github"
      },
      "original": {
        "owner": "nixos",
        "repo": "nixpkgs",
        "type": "github"
      }
    },
    "nixpkgs-lib": {
      "locked": {
        "lastModified": 1738452942,
        "narHash": "sha256-vJzFZGaCpnmo7I6i416HaBLpC+hvcURh/BQwROcGIp8=",
        "type": "tarball",
        "url": "https://github.com/NixOS/nixpkgs/archive/072a6db25e947df2f31aab9eccd0ab75d5b2da11.tar.gz"
      },
      "original": {
        "type": "tarball",
        "url": "https://github.com/NixOS/nixpkgs/archive/072a6db25e947df2f31aab9eccd0ab75d5b2da11.tar.gz"
      }
    }, ```
