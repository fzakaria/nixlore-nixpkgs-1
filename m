From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] little_boxes: init at 1.10.0
Date: Fri, 05 Apr 2024 11:52:38 +0000
Message-ID: <296973.rc1553494637@nixpkgs.nixlore.dev>
In-Reply-To: <296973.rc1550091550@nixpkgs.nixlore.dev>
References: <296973@nixpkgs.nixlore.dev> <296973.rc1550091550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296973#discussion_r1553494637
X-GitHub-Login: Aleksanaa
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

> Further, the whole text points to avoid changing the name for pname.

**The hyphenated style is preferred in all three package names**.

> Further, as far as I remember, SDL libs are underscored:

That does not prove that this preference is correct, or that it is correct to always adopt a package name the same with the upstream in this regard.
