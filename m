From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] itch: 26.1.2 -> 26.1.3
Date: Sat, 24 Feb 2024 21:15:54 +0000
Message-ID: <291193.rc1501698875@nixpkgs.nixlore.dev>
In-Reply-To: <291193.patch.78eaf072dbc1@nixpkgs.nixlore.dev>
References: <291193@nixpkgs.nixlore.dev> <291193.patch.78eaf072dbc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291193#discussion_r1501698875
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/itch/default.nix b/pkgs/games/itch/default.nix
> @@ -31,7 +31,7 @@ stdenvNoCC.mkDerivation rec {
>          owner = "itchio";
>          repo = pname;

Please don't use this.

`repo = pname;` is nice for DRY but creates a binding that goes too far.

See further information about this here: https://github.com/nix-community/nixpkgs-lint/issues/21
