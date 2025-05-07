From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mealie: install frontend dependencies with `--ignore-engines` until upstream supports Node.js 20+
Date: Wed, 07 May 2025 15:51:14 +0000
Message-ID: <403959.rc2077971165@nixpkgs.nixlore.dev>
In-Reply-To: <403959.patch.2920c52a809e@nixpkgs.nixlore.dev>
References: <403959@nixpkgs.nixlore.dev> <403959.patch.2920c52a809e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403959#discussion_r2077971165
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mealie/mealie-frontend.nix b/pkgs/by-name/me/mealie/mealie-frontend.nix
> @@ -29,7 +29,10 @@ stdenv.mkDerivation {
>      export HOME=$(mktemp -d)

Drive-by comment: we could use `writableTmpDirAsHomeHook` for this.
