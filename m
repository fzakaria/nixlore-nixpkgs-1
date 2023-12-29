From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtx: add simple version test
Date: Fri, 29 Dec 2023 15:01:43 +0000
Message-ID: <277525.rc1438292654@nixpkgs.nixlore.dev>
In-Reply-To: <277525.patch.e4776929d17e@nixpkgs.nixlore.dev>
References: <277525@nixpkgs.nixlore.dev> <277525.patch.e4776929d17e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277525#discussion_r1438292654
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/rtx/default.nix b/pkgs/tools/misc/rtx/default.nix
> @@ -1,16 +1,18 @@
> -{ lib
> -, nix-update-script
> -, rustPlatform
> +{ Security

Undo everything unrelated to the title of your PR.
