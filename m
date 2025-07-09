From: "felipeqq2" <felipeqq2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: strawberry: crash when selecting a file
Date: Wed, 09 Jul 2025 20:43:16 +0000
Message-ID: <423623.c3053949340@nixpkgs.nixlore.dev>
In-Reply-To: <423623@nixpkgs.nixlore.dev>
References: <423623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423623#issuecomment-3053949340
X-GitHub-Login: felipeqq2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixos-24.11` crashes, while `nixos-25.05`  does not, because #358024 updated the default package to Qt 6. Running `nix run github:NixOS/nixpkgs/nixos-24.11#strawberry-qt6` still crashes.
