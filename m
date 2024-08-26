From: "Naitrate" <Naitrate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Package_request:_kando_=F0=9F=A5=A7_The_Cross-Platform_Pie_?= =?utf-8?q?Menu.?=
Date: Mon, 26 Aug 2024 23:28:00 +0000
Message-ID: <297267.c2311282782@nixpkgs.nixlore.dev>
In-Reply-To: <297267@nixpkgs.nixlore.dev>
References: <297267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297267#issuecomment-2311282782
X-GitHub-Login: Naitrate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nix-shell -I nixpkgs=https://github.com/TomaSajt/nixpkgs/archive/kando.tar.gz -p kando`
> 
> and then run `kando`

Sweet, this works fine. Got Kando up and running on my install of KDE Plasma. It's just currently missing a shortcut, but I'd imagine that the reason why it doesn't have that is because of how nix-shell functions.
