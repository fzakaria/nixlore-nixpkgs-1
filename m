From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: correct update script
Date: Sun, 02 Jun 2024 19:26:49 +0000
Message-ID: <314234.rc1623639032@nixpkgs.nixlore.dev>
In-Reply-To: <314234.rc1623638059@nixpkgs.nixlore.dev>
References: <314234@nixpkgs.nixlore.dev> <314234.rc1623638059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314234#discussion_r1623639032
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git/update.sh b/pkgs/applications/version-management/git/update.sh
> @@ -10,7 +10,7 @@ targetVersion="${1:-$latestTag}"
>  if [ ! "${oldVersion}" = "${targetVersion}" ]; then
>    update-source-version git "${targetVersion}"
>    nixpkgs="$(git rev-parse --show-toplevel)"
> -  default_nix="$nixpkgs/pkgs/applications/version-management/git-and-tools/git/default.nix"
> +  default_nix="$nixpkgs/pkgs/applications/version-management/git/default.nix"

I aimed to make the minimal change to get this working; I have no objection to making more extensive changes, but I'd like to defer to folk with more experience on this!
