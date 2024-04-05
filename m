From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] little_boxes: init at 1.10.0
Date: Fri, 05 Apr 2024 11:11:49 +0000
Message-ID: <296973.rc1553439296@nixpkgs.nixlore.dev>
In-Reply-To: <296973.rc1550091550@nixpkgs.nixlore.dev>
References: <296973@nixpkgs.nixlore.dev> <296973.rc1550091550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296973#discussion_r1553439296
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/little_boxes/package.nix b/pkgs/by-name/li/little_boxes/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +, fetchFromGitHub
> +, installShellFiles
> +, testers
> +, little_boxes
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "little_boxes";

The block of text you highlighted does not say "underscores **should** be converted to dashes". It says dashes **should not** be converted to underscores.

Further, the whole text points to avoid changing the name for `pname`.

Further, as far as I remember, SDL libs are underscored:

https://github.com/NixOS/nixpkgs/blob/master/pkgs%2Fdevelopment%2Flibraries%2FSDL2_image%2Fdefault.nix#L7
