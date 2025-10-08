From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] zotero{,-beta}: refactor & update
Date: Wed, 08 Oct 2025 09:23:29 +0000
Message-ID: <409474.rc2413195698@nixpkgs.nixlore.dev>
In-Reply-To: <409474.patch.b51f443dbfd8@nixpkgs.nixlore.dev>
References: <409474@nixpkgs.nixlore.dev> <409474.patch.b51f443dbfd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409474#discussion_r2413195698
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zotero-beta/package.nix b/pkgs/by-name/zo/zotero-beta/package.nix
> @@ -1,131 +1,35 @@
> [...]
> -    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
> -    license = licenses.agpl3Only;
> -    platforms = [ "x86_64-linux" ];
> -    maintainers = with maintainers; [
> +    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
> +    license = lib.licenses.agpl3Only;
> +    platforms = [
> +      "x86_64-linux"

add ''aarch64-linux"
