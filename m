From: "Naitrate" <Naitrate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Package_request:_kando_=F0=9F=A5=A7_The_Cross-Platform_Pie_?= =?utf-8?q?Menu.?=
Date: Sat, 26 Oct 2024 20:31:13 +0000
Message-ID: <297267.c2439728232@nixpkgs.nixlore.dev>
In-Reply-To: <297267@nixpkgs.nixlore.dev>
References: <297267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297267#issuecomment-2439728232
X-GitHub-Login: Naitrate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, for those wondering, if you run it through nixshell, the shortcuts won't work.

So I managed to add it to my own dotfiles by adding this flake, and then adding kando under the outputs:
`kando.url = "github:TomaSajt/nixpkgs/kando";`

Afterwards, I add this to my "systemPackages = with pkgs;":
`inputs.kando.legacyPackages.${pkgs.system}.kando`

Just tested out this package, and it works.
