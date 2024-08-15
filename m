From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot_4: 4.2.2 -> 4.3
Date: Thu, 15 Aug 2024 20:33:40 +0000
Message-ID: <334942.c2292188605@nixpkgs.nixlore.dev>
In-Reply-To: <334942@nixpkgs.nixlore.dev>
References: <334942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334942#issuecomment-2292188605
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Haskellered FYI whenever bumping Godot 4 you have to also bump the [templates](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/go/godot_4-export-templates/package.nix). Or else it will just fail for everyone.

(And version has `-stable`. That has to be included to match upstream tag.)
