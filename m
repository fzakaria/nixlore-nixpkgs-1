From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doomretro: 5.3 -> 5.4
Date: Fri, 03 May 2024 08:27:23 +0000
Message-ID: <308519.c2092546840@nixpkgs.nixlore.dev>
In-Reply-To: <308519@nixpkgs.nixlore.dev>
References: <308519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308519#issuecomment-2092546840
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package is called with

```nix
  doomretro = callPackage ../games/doom-ports/doomretro {
    inherit (darwin.apple_sdk.frameworks) Cocoa;
  };
```

which I'm not sure how to migrate. Please open a new PR for that, then.
