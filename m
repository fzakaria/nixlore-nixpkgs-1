From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.audiofs: init at 0.3
Date: Mon, 28 Oct 2024 22:32:30 +0000
Message-ID: <337568.rc1819854955@nixpkgs.nixlore.dev>
In-Reply-To: <337568.patch.d61289fc0775@nixpkgs.nixlore.dev>
References: <337568@nixpkgs.nixlore.dev> <337568.patch.d61289fc0775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337568#discussion_r1819854955
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/audiofs/default.nix b/pkgs/development/python-modules/audiofs/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    rev = "4fc4a5e432c9eae6b051918d62145236d8fbbd13";
> +    hash = "sha256-DcLR3soQd/5iXEmqVtRMWFsQWl+MubRCx9IcucWNp7c=";
> +  };
> +
> +  patches = [
> +    (fetchpatch {
> +      name = "drop-python2-support.patch";
> +      url = "https://patch-diff.githubusercontent.com/raw/steelcandy2/audiofs/pull/1.patch";

Not a good URL. Content will change if PR 1 changes.
