From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: fix and improve some `src`s
Date: Sat, 05 Apr 2025 21:27:38 +0000
Message-ID: <391262.rc2029974079@nixpkgs.nixlore.dev>
In-Reply-To: <391262.patch.f585b6c33a92@nixpkgs.nixlore.dev>
References: <391262@nixpkgs.nixlore.dev> <391262.patch.f585b6c33a92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391262#discussion_r2029974079
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchurl/mirrors.nix b/pkgs/build-support/fetchurl/mirrors.nix
> @@ -215,13 +215,19 @@
>  
>    # SAMBA
>    samba = [
> -    "https://www.samba.org/ftp/"
> -    "http://www.samba.org/ftp/"
> +    "https://download.samba.org/pub/"
> +    "http://download.samba.org/pub/"

Verified by looking at the diff between these two.
