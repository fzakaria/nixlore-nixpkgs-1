From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Package_request:_kando_=F0=9F=A5=A7_The_Cross-Platform_Pie_?= =?utf-8?q?Menu.?=
Date: Mon, 26 Aug 2024 22:02:04 +0000
Message-ID: <297267.c2311178853@nixpkgs.nixlore.dev>
In-Reply-To: <297267@nixpkgs.nixlore.dev>
References: <297267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297267#issuecomment-2311178853
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Finally got it to compile from source, though it looks a bit buggy for me (I'm using i3 as the wm, probably that's the issue)
> 
> Got an idea on how I can test this package out, so I can see if it runs on Plasma?

`nix-shell -I nixpkgs=https://github.com/TomaSajt/nixpkgs/archive/kando.tar.gz -p kando`

and then run `kando`

---
or just clone my branch, and run `nix-build -A kando` and then run `result/bin/kando`
