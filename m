From: "kaelte" <kaelte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] idris2Packages.pack: fix runtime building of Idris2 versions
Date: Sun, 08 Dec 2024 19:30:32 +0000
Message-ID: <362622.c2526343919@nixpkgs.nixlore.dev>
In-Reply-To: <362622@nixpkgs.nixlore.dev>
References: <362622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362622#issuecomment-2526343919
X-GitHub-Login: kaelte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Within the following NixShell, 
```
nix-shell -I nixpkgs=https://github.com/mattpolzin/nixpkgs/archive/f1beac4cd1023cb0d81ef32264fbc781f34f7776.tar.gz -p idris2Packages.pack
```
the commands `pack install algebra` and `pack new lib tut` work es expected.
