From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yesplaymusic: 0.4.7 -> 0.4.8-2
Date: Thu, 21 Mar 2024 14:55:14 +0000
Message-ID: <297735.c2012521931@nixpkgs.nixlore.dev>
In-Reply-To: <297735@nixpkgs.nixlore.dev>
References: <297735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297735#issuecomment-2012521931
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~x86_64-darwin:~~ Fixed
```
❯ nix run github:NixOS/nixpkgs/45555fe661cc6b2d63e26195384dd1939cea4434#yesplaymusic
error: builder for '/nix/store/wp82xxfwdh131p5g5gx443r1l45vr79h-yesplaymusic-0.4.8-2.drv' failed with exit code 1;
       last 4 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/hzcwzzmswvycv6nn0jbg5p7p5n7505ai-YesPlayMusic-mac-0.4.8-x64.dmg
       > error: only HFS file systems are supported.
       > do not know how to unpack source archive /nix/store/hzcwzzmswvycv6nn0jbg5p7p5n7505ai-YesPlayMusic-mac-0.4.8-x64.dmg
       For full logs, run 'nix log /nix/store/wp82xxfwdh131p5g5gx443r1l45vr79h-yesplaymusic-0.4.8-2.drv'.
```
