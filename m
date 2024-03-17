From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The `Hamster` application crashes upon start-up
Date: Sun, 17 Mar 2024 01:31:57 +0000
Message-ID: <289433.c2002246346@nixpkgs.nixlore.dev>
In-Reply-To: <289433@nixpkgs.nixlore.dev>
References: <289433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289433#issuecomment-2002246346
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Considering you are on NixOS try with module option instead:
`programs.hamster.enable = true;`
From your error it seems to be related to dbus permissions and module has it:
https://github.com/NixOS/nixpkgs/blob/299d4668ba61600311553920d9fd9c102145b2cb/nixos/modules/programs/hamster.nix#L13
