From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/56] treewide/nixos: remove `with lib;` part 6
Date: Tue, 10 Dec 2024 15:47:54 +0000
Message-ID: <337780.rc1878350569@nixpkgs.nixlore.dev>
In-Reply-To: <337780.r2492763728@nixpkgs.nixlore.dev>
References: <337780@nixpkgs.nixlore.dev> <337780.r2492763728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337780#discussion_r1878350569
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/yggdrasil.nix b/nixos/modules/services/networking/yggdrasil.nix

revert this file; no `with lib` changes
