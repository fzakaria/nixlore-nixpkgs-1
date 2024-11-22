From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_=5F7zz:_24.05_=E2=86=92_24.06?=
Date: Fri, 22 Nov 2024 09:29:09 +0000
Message-ID: <318506.rc1853602374@nixpkgs.nixlore.dev>
In-Reply-To: <318506.patch.874242dca32c@nixpkgs.nixlore.dev>
References: <318506@nixpkgs.nixlore.dev> <318506.patch.874242dca32c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318506#discussion_r1853602374
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/7zz/update.sh b/pkgs/tools/archivers/7zz/update.sh
> @@ -14,37 +11,5 @@ if [[ "$OLD_VERSION" == "$NEW_VERSION" ]]; then
> [...]
> -echo "updating free hash"
> -sed -i "s@free = \"$OLD_FREE_HASH\";@free = \"$NEW_FREE_HASH\";@" "$DRV_DIR/default.nix"
> -echo "updating unfree hash"
> -sed -i "s@unfree = \"$OLD_UNFREE_HASH\";@unfree = \"$NEW_UNFREE_HASH\";@" "$DRV_DIR/default.nix"
> -
> -echo "done"
> +update-source-version _7zz "$NEW_VERSION"
> +update-source-version _7zz-rar "$NEW_VERSION" --ignore-same-version

oh nice
