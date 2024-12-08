From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] listmonk: 3.0.0 -> 4.1.0
Date: Sun, 08 Dec 2024 01:03:58 +0000
Message-ID: <360025.rc1874588710@nixpkgs.nixlore.dev>
In-Reply-To: <360025.patch.bd391ad92ae5@nixpkgs.nixlore.dev>
References: <360025@nixpkgs.nixlore.dev> <360025.patch.bd391ad92ae5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360025#discussion_r1874588710
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/listmonk/frontend.nix b/pkgs/by-name/li/listmonk/frontend.nix

I think this was fine in it's own file

Alternatively we could bring in the yarn cache and run the appropriate hooks in the main derivation to build the backend and frontend at the same time (sorta like [Tauri apps](https://nixos.org/manual/nixpkgs/stable/#tauri-hook)). That may be a bit nicer than having a separate derivation at all
