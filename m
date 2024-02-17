From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: bind: 9.18.21 -> 9.18.24 #288662
Date: Sat, 17 Feb 2024 21:36:38 +0000
Message-ID: <289554.c1950375904@nixpkgs.nixlore.dev>
In-Reply-To: <289554@nixpkgs.nixlore.dev>
References: <289554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289554#issuecomment-1950375904
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok if you're going to use the flake syntax the command you'll want to try is `nix build github:nixos/nixpkgs/f896ce73af919e29890120865a4222b2630f3126#bind --rebuild`
