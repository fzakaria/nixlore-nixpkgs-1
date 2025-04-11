From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/television: init module
Date: Fri, 11 Apr 2025 11:29:28 +0000
Message-ID: <397872.c2796641769@nixpkgs.nixlore.dev>
In-Reply-To: <397872@nixpkgs.nixlore.dev>
References: <397872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397872#issuecomment-2796641769
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this should be an option of each shell's nix module.

You can just host the options in a single file and apply them on `mkIf`, like direnv does for all shells: https://github.com/NixOS/nixpkgs/blob/37697c4d776f3f72cbb72dbf143dfaeb96a7ae68/nixos/modules/programs/direnv.nix#L79-L112
