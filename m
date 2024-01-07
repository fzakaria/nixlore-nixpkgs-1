From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: feishin
Date: Sun, 07 Jan 2024 14:58:24 +0000
Message-ID: <262739.c1880082608@nixpkgs.nixlore.dev>
In-Reply-To: <262739@nixpkgs.nixlore.dev>
References: <262739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262739#issuecomment-1880082608
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, the version of electron used needs to be bumped in https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/applications/audio/feishin/linux.nix (`electron_24` → `electron_27`). However, when I do this and bump the version feishin does not work correctly, only showing a blank windown when I launch it.
