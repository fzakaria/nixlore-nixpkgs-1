From: "ruro" <ruro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rendering crashing in kdenlive (again)
Date: Fri, 26 Jul 2024 14:48:29 +0000
Message-ID: <329747.c2252929778@nixpkgs.nixlore.dev>
In-Reply-To: <329747@nixpkgs.nixlore.dev>
References: <329747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329747#issuecomment-2252929778
X-GitHub-Login: ruro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`kdePackages` is plasma6? Wow, that's quite a foot gun. Shouldn't it be called `plasma6Packages`?

Also, `nix run github:nixos/nixpkgs/68c9ed8bbed9dfce253cc91560bf9043297ef2fe#plasma5Packages.kdenlive` fails with the same error.
