From: "j0lol" <j0lol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] notesnook: 2.6.1 -> 3.0.6
Date: Sun, 26 May 2024 09:25:42 +0000
Message-ID: <314730.c2132150736@nixpkgs.nixlore.dev>
In-Reply-To: <314730@nixpkgs.nixlore.dev>
References: <314730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314730#issuecomment-2132150736
X-GitHub-Login: j0lol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Issue on darwin aarch64: 
```
error: builder for '/nix/store/9wjmrz9nfmnjn4k9lhcvpxsiwwkfyaam-notesnook-3.0.6.drv' failed with exit code 1;
       last 4 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/afwks9bv2y2fik98a62bb68j8jbhv3bs-notesnook_mac_arm64.dmg
       > error: only HFS file systems are supported.
       > do not know how to unpack source archive /nix/store/afwks9bv2y2fik98a62bb68j8jbhv3bs-notesnook_mac_arm64.dmg
       For full logs, run 'nix log /nix/store/9wjmrz9nfmnjn4k9lhcvpxsiwwkfyaam-notesnook-3.0.6.drv'.
```

DMG looks fine?
![image](https://github.com/NixOS/nixpkgs/assets/24716467/d8c4348d-43b9-4645-bbe9-32c75dadfd20)
