From: "maxhbr" <maxhbr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: The hash of the segger-jlink x86_64-linux in version 794l is wrong
Date: Fri, 15 Mar 2024 08:10:49 +0000
Message-ID: <296100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296100
X-GitHub-Login: maxhbr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/295ee8d482bc8620fa2c3757c7a95a7e824222bc/pkgs/by-name/se/segger-jlink/package.nix#L18

but the build returns:
```
error: hash mismatch in fixed-output derivation '/nix/store/3g5byb94ccj52l2irzx57sq3xglx7w9h-JLink_Linux_V794l_x86_64.tgz.drv':
         specified: sha256-CELUteYzy0oMxDonOot+DR5MgGjSRwLgRCbJRAaS/EY=
            got:    sha256-xo7QpRG3ueZkvknkpXpYmn/eMLj6e2mGoaN7ZdbDQgU=
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/296100
